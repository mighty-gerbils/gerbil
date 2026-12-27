/** A token of JavaScript; after is the token before it that isn't space or a comment. */
export interface Token {
  text: string;
  index: number;
  kind: 'space' | 'comment' | 'string' | 'template' | 'regexp' | 'name' | 'punct';
  after?: Token;
}

/** The tokens of code, in order, with nothing left out. */
export function tokens(code: string): Generator<Token>;
