import random,sys
T=[('int8_t',8,1),('uint8_t',8,0),('int16_t',16,1),('uint16_t',16,0),('int32_t',32,1),('uint32_t',32,0),('int64_t',64,1),('uint64_t',64,0),('double',0,1),('float',0,1)]
seed=int(sys.argv[1]);random.seed(seed)
vars=[]
def lit():
    v=random.choice([0,1,2,3,7,127,128,255,256,32767,65535,2147483647,4294967295,random.getrandbits(31),random.getrandbits(63)])
    s=random.choice(['','u','l','ul'])
    return f"{v}{s}"
def expr(d,ints=True):
    if d==0:
        c=[v for v in vars if (v[1]>0 or not ints)]
        return random.choice(c)[3] if c and random.random()<.75 else lit()
    k=random.random()
    if k<.45:
        op=random.choice(['+','-','*','&','|','^']) if ints else random.choice(['+','-','*'])
        return f"({expr(d-1,ints)} {op} {expr(d-1,ints)})"
    if k<.55: return f"({expr(d-1)} {random.choice(['<<','>>'])} {random.randint(0,7)})"
    if k<.62: return f"({expr(d-1)} {random.choice(['/','%'])} (({expr(d-1)} & 15) + 1))"
    if k<.72: return f"({expr(d-1,ints)} {random.choice(['<','>','<=','>=','==','!='])} {expr(d-1,ints)})"
    if k<.80: return f"({expr(d-1)} ? {expr(d-1,ints)} : {expr(d-1,ints)})"
    if k<.88: return f"(({random.choice(T[:8])[0]}){expr(d-1)})"
    if k<.94: return f"({random.choice(['~','-','!'])}{expr(d-1)})"
    return f"({expr(d-1)} {random.choice(['&&','||'])} {expr(d-1)})"
print("#lang :c\n#include <stdio.h>\n#include <stdint.h>\nstruct s { int a:5; unsigned b:7; int16_t c; int64_t d; uint8_t e[3]; };")
for i in range(6):
    t=random.choice(T[:8]);print(f"{random.choice(['static ',''])}{t[0]} g{i} = ({t[0]}){lit()};");vars.append((*t,f"g{i}"))
fs=[]
for f in range(4):
    keep=list(vars);ps=[(*random.choice(T[:8]),f"p{i}") for i in range(3)];vars+=ps
    r=random.choice(T[:8])[0]
    print(f"static {r} f{f}({', '.join(p[0]+' '+p[3] for p in ps)}) {{\n  struct s s = {{{lit()} & 7, 3, 4, 5, {{1,2,3}}}};")
    vars+=[('',5,1,'s.a'),('',7,0,'s.b'),('',16,1,'s.c'),('',64,1,'s.d'),('',8,0,'s.e[1]')]
    for i in range(3):
        t=random.choice(T);print(f"  {t[0]} l{i} = {expr(2)};")
        if t[1]:vars.append((*t,f"l{i}"))
        else: print(f"  if (l{i} > 1e6 || l{i} < -1e6) l{i} = 3;"); print(f"  {t[0]} m{i} = l{i} * 0.5 + {random.randint(0,9)}; p0 += (int)m{i};")
    lv=[v for v in vars]
    def stmt(d,ind):
        k=random.random();sp='  '*ind
        v=random.choice(lv)[3]
        if d==0 or k<.5: print(f"{sp}{v} {random.choice(['=','+=','-=','*=','^=','|=','&='])} {expr(3)};")
        elif k<.6: print(f"{sp}{random.choice([v+'++','--'+v])};")
        elif k<.8:
            print(f"{sp}if ({expr(2)}) {{");stmt(d-1,ind+1);stmt(d-1,ind+1);print(f"{sp}}} else {{");stmt(d-1,ind+1);print(f"{sp}}}")
        elif k<.9:
            print(f"{sp}for (int i{d} = 0; i{d} < {random.randint(1,6)}; i{d}++) {{");stmt(d-1,ind+1);print(f"{sp}  if ({expr(1)}) {random.choice(['break','continue'])};");stmt(d-1,ind+1);print(f"{sp}}}")
        else:
            print(f"{sp}switch ({expr(1)} & 3) {{");
            for c in range(3): print(f"{sp}case {c}:");stmt(d-1,ind+1);print(f"{sp}  break;" if random.random()<.6 else "")
            print(f"{sp}default:");stmt(d-1,ind+1);print(f"{sp}}}")
    for _ in range(6): stmt(3,1)
    calls=[f"f{g}({expr(1)}, {expr(1)}, {expr(1)})" for g in range(f)]
    print("  return "+" ^ ".join([expr(2)]+calls)+";\n}")
    vars[:]=keep
print("int main(void) {")
for i in range(5):
    for f in range(4): print(f'  printf("%lld\\n", (long long)f{f}({lit()}, {lit()}, {lit()}));')
for i in range(6): print(f'  printf("%lld\\n", (long long)g{i});')
print("  return 0;\n}")
