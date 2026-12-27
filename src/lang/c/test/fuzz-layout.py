# A program with random structs, for a seed: their layout with packed, aligned, _Alignas and #pragma pack, and what is in their
# bytes. What it prints has to be the same as with gcc -std=gnu17 -w
import random,sys
random.seed(int(sys.argv[1]))
R=random.random;C=random.choice
ints=[('signed char',8,1),('unsigned char',8,1),('short',16,2),('unsigned short',16,2),('int',32,4),('unsigned',32,4),('long',64,8),('unsigned long',64,8),('long long',64,8),('_Bool',1,1),('E8',8,1)]
others=[('float',4),('double',8),('void *',8)]
print('#lang :c\n#include <stdio.h>\n#include <stddef.h>\n#include <string.h>\n#include <stdlib.h>')
print('#define packed_ __attribute__((packed))\n#define A(n) __attribute__((aligned(n)))')
print('typedef enum __attribute__((__packed__)) { E0, E1, E9 = 200 } E8;')
print('typedef int i1 A(1); typedef int i2 A(2); typedef long l16 A(16); typedef short s8 A(8); typedef double d2 A(2); typedef i1 i4 A(4);')
typedefs=[('i1',32,1),('i2',32,2),('l16',64,16),('s8',16,8),('i4',32,4)]
print('static void dump(const char *name, const void *p, size_t n) { const unsigned char *b = p; printf("%s", name); for (size_t i = 0; i < n; i++) printf(" %02x", b[i]); printf("\\n"); }')
structs=[]
def member(n,sid):
    name=f'm{sid}_{n}';before='';after=''
    if R()<.18: before+=f'A({C([1,2,4,8,16,32])}) '
    if R()<.18: after+=f' A({C([1,2,4,8,16])})'
    if R()<.18: after+=' packed_'
    k=R()
    if k<.38:
        t,bits,al=C(ints if R()<.8 else typedefs);w=random.randint(1,bits)
        if R()<.12: return f'  {t} : {C([0,w])}{after};',None
        return f'  {before}{t} {name} : {w}{after};',(name,'bits',t)
    if k<.72:
        t,bits,al=C(ints if R()<.75 else typedefs)
        if R()<.15: before+=f'_Alignas({C([a for a in (1,2,4,8,16,32) if a>=al])}) '
        if (R()<.25 and al*8<=bits) or t=='_Bool': return f'  {before}{t} {name}[{random.randint(1,3)}]{after};',(name,'array',t)
        return f'  {before}{t} {name}{after};',(name,'int',t)
    if k<.85 or not structs:
        t,al=C(others)
        if t=='double' and R()<.3: t='d2'
        return f'  {before}{t} {name}{after};',(name,'pointer' if t=='void *' else 'float',t)
    s=C(structs)
    return f'  {before}{s} {name}{after};',(name,'struct',s)
tests=[]
for i in range(14):
    pack=C([1,2,4,8,16]) if R()<.25 else 0
    if pack: print(f'#pragma pack(push, {pack})')
    kind='union' if R()<.15 else 'struct'
    pre=C(['','','packed_ ',f'A({C([1,2,4,8,16,32])}) ','__attribute__((packed, aligned(4))) '])
    post=C(['','','',' packed_',f' A({C([2,8])})'])
    ms=[member(n,i) for n in range(random.randint(1,7))]
    inside=None
    if R()<.2:
        inner=[member(n,f'{i}i') for n in range(2)]
        inside=C(['struct','union'])
        ms.append((f'  {inside} {C(["","packed_ "])}{{\n  '+'\n  '.join(m[0] for m in inner)+'\n  };',None));ms+=[('',m[1]) for m in inner]
    print(f'{kind} {pre}s{i} {{');print('\n'.join(m[0] for m in ms if m[0]));print(f'}}{post};')
    if pack: print('#pragma pack(pop)')
    s=f'{kind} s{i}';structs.append(s)
    f=[f'  printf("{s} %zu %zu\\n", sizeof({s}), _Alignof({s}));',f'  {s} *p = malloc(sizeof *p); memset(p, 0, sizeof *p);']
    named=[m[1] for m in ms if m[1]]
    v=lambda:C(['-1','1','0x5a5a5a5a5a5a5a5al','0x123456789abcdefl','-77','200'])
    for name,k,t in named:
        if k!='bits': f.append(f'  printf("{name} %zu %zu\\n", offsetof({s}, {name}), _Alignof(((({s} *)0)->{name})));')
        if k in('int','bits'): f+=[f'  p->{name} = {v()}; printf("%lld\\n", (long long)p->{name}); dump("{name}", p, sizeof *p);',f'  p->{name} += 3; p->{name}++; p->{name} ^= 5; printf("%lld\\n", (long long)p->{name});']
        elif k=='array': f.append(f'  p->{name}[0] = {v()}; dump("{name}", p, sizeof *p);')
        elif k=='float': f.append(f'  p->{name} = 1.25; p->{name} *= 3; printf("%g\\n", (double)p->{name}); dump("{name}", p, sizeof *p);')
        elif k=='struct': f.append(f'  {t} x{name}; memset(&x{name}, 0x3c, sizeof x{name}); memcpy(&p->{name}, &x{name}, sizeof x{name}); p->{name} = x{name}; dump("{name}", p, sizeof *p); printf("%d\\n", memcmp(&x{name}, &p->{name}, sizeof x{name}));')
        elif k=='pointer': f.append(f'  p->{name} = p; printf("%d\\n", p->{name} == (void *)p); p->{name} = NULL;')
    # not two values for the members of one union: what is left of the first is up to the compiler
    ok=[(n,k,t) for n,k,t in named if k in('int','bits','float') and not (inside=='union' and n==f'm{i}i_1')]
    if ok:
        if kind=='union': ok=[C(ok)]
        init=', '.join(f'.{n} = {v() if k!="float" else 2.5}' for n,k,t in ok)
        zero=lambda x:f'memset({x}, 0, sizeof *{x});'
        f.append(f'  static {s} st = {{{init}}}; dump("static", &st, sizeof st);')
        f.append(f'  {s} a[2], *q = a + 1; memset(a, 0, sizeof a); a[1] = st; dump("array", a, sizeof a); printf("%td\\n", (char *)&q->{ok[0][0]} - (char *)a);' if ok[0][1]!='bits' else f'  {s} a[2]; memset(a, 0, sizeof a); a[1] = st; dump("array", a, sizeof a);')
    f.append('  free(p);')
    tests.append(f'static void t{i}(void) {{\n'+'\n'.join(f)+'\n}')
print('\n'.join(tests))
print('int main(void) { '+' '.join(f't{i}();' for i in range(14))+' return 0; }')
