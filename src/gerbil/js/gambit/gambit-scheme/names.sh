# Shell functions that hide the global names of the javascript from gambit. They use:
#   gambit_js  gambit's library, _gambit.js
#   link_js    the link file of the program, which has the runtime
#   gambit_src the directory with loader.js, lex.js and module.js

# assigned_names <file>: the names that the code from gambit assigns to without a
# declaration, so that they become global. It doesn't matter if there are too many.
assigned_names() {
    (grep -oE '(^|[^A-Za-z0-9_$.])_[A-Za-z0-9_$]+ *=' "$1" | grep -oE '_[A-Za-z0-9_$]+'
     printf '%s\n' child_process foreign main_vm os typ vm) | sort -u
}

# declare_names <file> <name> ...: declare them as variables, except for the given names
declare_names() {
    file="$1"; shift
    (grep -oE '^(var|let|const|function|class) +[A-Za-z0-9_$]+' "${file}" | sed 's/.* //'
     printf '%s\n' "$@") | sort -u > "${file}.declared"
    assigned_names "${file}" | comm -23 - "${file}.declared" |
    sed '1s/^/var /; $!s/$/,/; $s/$/;/'
    rm "${file}.declared"
}

# register_names: the letters of the registers of gambit's virtual machine, such as _a.
# These are the names with one letter that change after their definition. The link file
# has the runtime.
register_names() {
    cat "${link_js}" "${gambit_js}" |
    grep -oE '(^|[^A-Za-z0-9_$.])(_[A-Za-z] *[-+]?=|(\+\+|--)_[A-Za-z])($|[^=>A-Za-z0-9_$])' |
    grep -oE '_[A-Za-z]' | sort | uniq -c | awk '$1 > 2 { printf "%s", substr($2, 2) }'
}

# share_registers <file>: put the registers in an object named RTS, for compiled modules
# that are loaded later. This is also about 8 times faster than to have them as variables
# of a function, which v8 doesn't optimize well when they change all the time.
share_registers() {
    registers="$(register_names)"
    echo "const RTS = { registers: '${registers}' };"
    register="s/(^|[^A-Za-z0-9_$.\"'])(_[${registers}])($|[^A-Za-z0-9_$])/\\1RTS.\\2\\3/g"
    # twice, as a match includes the character before the next one
    sed -E -e "${register}" -e "${register}" "$1"
}

# runtime_names: the procedures of gambit's runtime, also for modules that are loaded later.
# They are in an object of their own, as RTS is only fast when it is small. The setters let
# a module replace one for the runtime, as in RTS.names._thread_save2 = wrapper.
runtime_names() {
    echo "RTS.names = {"
    { grep -oE '^_[A-Za-z0-9_$]+ = ' "${link_js}"
      # and what the library has for the operating system and the heartbeat
      grep -oE '^ *_((os|Device|async|callback)_[A-Za-z0-9_]+|heartbeat_time) = ' "${gambit_js}"
    } | tr -d ' =' | sort -u |
    grep -vE "^_[$(register_names)]\$" |
    sed 's/.*/get & () { return &; }, set & (v) { & = v; },/'
    echo "};"
}

# program_js <file> ...: the program, with the compiled files
program_js() {
    cat "${link_js}" "${gambit_js}"
    runtime_names
    # This code runs inside a function. Inline the tokenizer instead of importing it.
    sed 's/^export //' "${gambit_src}/lex.js"
    sed '/^import { tokens }/d; s/^export //' "${gambit_src}/module.js" | sed '/^\/\*\*/,$d'
    cat "${gambit_src}/loader.js" "$@"
}

# hide_names <file> <code>: the program in a function, so that its names aren't global,
# with code to run at the end. fs.js can define the parameters.
hide_names() {
    share_registers "$1" > "$1.shared"
    echo "(function (_os_fs, _os_buffer) {"
    declare_names "$1.shared" _os_fs _os_buffer
    cat "$1.shared"
    rm "$1.shared"
    echo "$2"
    echo "})(typeof _os_fs === 'undefined' ? undefined : _os_fs,"
    echo "   typeof _os_buffer === 'undefined' ? undefined : _os_buffer);"
}

# module <file>: the program as a javascript module that exports a function to start it.
# It always takes gambit's path for node, with what that needs as parameters; see
# host.js. Modules are strict, where this is undefined in functions.
module() {
    params="_os_fs _os_buffer process require setImmediate __filename
            _ready _failed"
    share_registers "$1" > "$1.shared"
    echo "export default function ($(echo ${params} | sed 's/ /, /g')) {"
    declare_names "$1.shared" ${params}
    sed 's/this === this\.window/false/; s/this !== this\.window/true/' "$1.shared"
    rm "$1.shared"
    echo "}"
}
