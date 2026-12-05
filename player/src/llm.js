// Local LLM in the browser via wllama (llama.cpp compiled to WebAssembly).
// CPU by default, WebGPU when the browser has it. Models are GGUF files; once
// downloaded they are kept in the browser's cache, so later sessions work offline.

import { Wllama } from '../vendor/wllama/index.js';

const HF = 'https://huggingface.co';
export const MODELS = [
  {
    id: 'local',
    label: 'Bundled model (models/model.gguf next to this page)',
    url: new URL('../models/model.gguf', import.meta.url).href,
  },
  {
    id: 'qwen2.5-0.5b',
    label: 'Qwen2.5 0.5B Instruct, about 400 MB, fastest',
    url: `${HF}/Qwen/Qwen2.5-0.5B-Instruct-GGUF/resolve/main/qwen2.5-0.5b-instruct-q4_k_m.gguf`,
  },
  {
    id: 'qwen2.5-1.5b',
    label: 'Qwen2.5 1.5B Instruct, about 1.1 GB, better',
    url: `${HF}/Qwen/Qwen2.5-1.5B-Instruct-GGUF/resolve/main/qwen2.5-1.5b-instruct-q4_k_m.gguf`,
  },
  {
    id: 'llama3.2-1b',
    label: 'Llama 3.2 1B Instruct, about 800 MB',
    url: `${HF}/bartowski/Llama-3.2-1B-Instruct-GGUF/resolve/main/Llama-3.2-1B-Instruct-Q4_K_M.gguf`,
  },
];

export async function bundledModelAvailable() {
  try {
    const r = await fetch(MODELS[0].url, { method: 'HEAD' });
    return r.ok && Number(r.headers.get('content-length') || 1) > 1e6;
  } catch {
    return false;
  }
}

export class LocalLLM {
  constructor() {
    this.w = null;
    this.name = null;
    this.busy = Promise.resolve();
  }

  async _fresh() {
    if (this.w) { try { await this.w.exit(); } catch {} }
    const base = new URL('../vendor/wllama/', import.meta.url).href;
    this.w = new Wllama({ default: `${base}wllama.wasm` }, { suppressNativeLog: true, allowOffline: true });
    this.w.setCompat({ wasm: `${base}compat/wllama.wasm` }); // Safari / older browsers, served locally
    return this.w;
  }

  async loadUrl(url, onProgress = () => {}) {
    const w = await this._fresh();
    await w.loadModelFromUrl(url, {
      n_ctx: 4096,
      progressCallback: ({ loaded, total }) => onProgress(loaded, total),
    });
    this.name = decodeURIComponent(url.split('/').pop());
  }

  async loadFile(file) {
    const w = await this._fresh();
    await w.loadModel([file], { n_ctx: 4096 });
    this.name = file.name;
  }

  get ready() { return !!this.w?.isModelLoaded(); }

  /** Chat completion; calls are queued so only one runs at a time. */
  complete(messages, { grammar, maxTokens = 48, temperature = 0.2 } = {}) {
    const run = async () => {
      const res = await this.w.createChatCompletion({
        messages,
        max_tokens: maxTokens,
        temperature,
        top_k: 20,
        ...(grammar ? { grammar } : {}),
      });
      return res.choices?.[0]?.message?.content ?? '';
    };
    const p = this.busy.then(run, run);
    this.busy = p.catch(() => {});
    return p;
  }
}
