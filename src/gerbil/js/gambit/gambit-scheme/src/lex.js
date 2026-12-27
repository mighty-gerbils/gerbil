// Split JavaScript into tokens, enough to tell code from the text of strings, comments and
// regular expressions. The scanners of module.js use it on the output of gsc, which has the
// JavaScript of ##inline-host-expression in it.
//
// A / starts a regular expression where an expression can begin: at the start, after an
// operator or an opening bracket, after a keyword such as return, and after the ) of the
// condition of if, while, for or with. After a name, a number, a string, another ) or a
// postfix ++ or -- it divides. Comments count as space between two tokens.

// keywords that an expression can follow
const BEFORE_EXPRESSION = new Set(['return', 'typeof', 'instanceof', 'in', 'of', 'new', 'delete',
  'void', 'throw', 'case', 'do', 'else', 'yield', 'await', 'extends']);

// statements whose condition in parentheses a statement follows
const CONTROL = new Set(['if', 'while', 'for', 'with']);

const PART = new RegExp([
  String.raw`\s+`,
  String.raw`\/\/[^\n]*`,
  String.raw`\/\*[\s\S]*?\*\/`,
  String.raw`"(?:\\[\s\S]|[^"\\\n])*"`,
  String.raw`'(?:\\[\s\S]|[^'\\\n])*'`,
  String.raw`[\w$]+`,
  String.raw`\+\+|--`,
  String.raw`[\s\S]`,
].join('|'), 'y');

// the text of a template from its ` or the } of a substitution, to its end or the next ${
const TEMPLATE = /[`}](?:\\[\s\S]|[^`\\$]|\$(?!\{))*(?:`|\$\{)?/y;

const REGEXP = /\/(?![*/])(?:\\.|\[(?:\\.|[^\]\\\n])*\]|[^/\\\n[])+\/[a-z]*/y;

function kindOf(text) {
  const c = text[0];
  if (/\s/.test(c)) return 'space';
  if (text.startsWith('//') || text.startsWith('/*')) return 'comment';
  if (text.length > 1 && (c === '"' || c === "'")) return 'string';
  if (/[\w$]/.test(c)) return 'name';
  return 'punct';
}

/**
 * The tokens of code, in order, with nothing left out: { text, index, kind, after }, where
 * kind is space, comment, string, template, regexp, name or punct, and after is the token before
 * it that isn't space or a comment.
 */
export function* tokens(code) {
  let expression = true;                // can an expression begin here
  const parens = [];                    // for each open (, is it the condition of a statement
  const braces = [];                    // for each open {, is it a substitution in a template
  let last;                             // the last token that isn't space or a comment
  let beforeLast;
  for (let index = 0; index < code.length;) {
    let text, kind;
    if (expression && code[index] === '/') {
      REGEXP.lastIndex = index;
      const match = REGEXP.exec(code);
      if (match) [text, kind] = [match[0], 'regexp'];
    }
    if (!text && (code[index] === '`' || (code[index] === '}' && braces.at(-1)))) {
      if (code[index] === '}') braces.pop();
      TEMPLATE.lastIndex = index;
      text = TEMPLATE.exec(code)[0];
      kind = 'template';
    }
    if (!text) {
      PART.lastIndex = index;
      text = PART.exec(code)[0];
      kind = kindOf(text);
    }
    const token = { text, index, kind, after: last };
    yield token;
    index += text.length;
    if (kind === 'space' || kind === 'comment') continue;
    const property = last?.text === '.';
    if (kind === 'name') expression = !property && BEFORE_EXPRESSION.has(text);
    else if (kind === 'string' || kind === 'regexp') expression = false;
    else if (kind === 'template') {
      expression = text.endsWith('${');
      if (expression) braces.push(true);
    }
    else if (text === '(') {
      parens.push(last?.kind === 'name' && CONTROL.has(last.text) && beforeLast?.text !== '.');
      expression = true;
    }
    else if (text === ')') expression = parens.pop() === true;
    else if (text === ']') expression = false;
    else if (text === '++' || text === '--') {
      // after an operand it ends one, as in x++ / 2, and before one it begins one: either way
      // what can come next is as before
    }
    else if (text === '{') {
      braces.push(false);
      expression = true;
    }
    else if (text === '}') {
      braces.pop();
      expression = true;
    }
    else expression = true;             // an operator, a comma, a ;
    beforeLast = last;
    // Keep one predecessor without retaining the entire token stream.
    last = { text, index, kind };
  }
}
