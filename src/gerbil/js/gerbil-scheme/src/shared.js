// The Gerbil that all the modules from gerbil-loader run in
import { createGerbil, bundled } from './runtime.js';

export { bundled };

export const gerbil = await createGerbil();
