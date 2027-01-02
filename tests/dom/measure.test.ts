import { afterEach, beforeEach, describe, expect, it } from "bun:test";
import { defaultMeasurer, forgetTextWidths } from "../../js/measure.js";

const globals = globalThis as Record<string, unknown>;
let calls: string[] = [];

// A canvas whose width is the text length times the pixel size, so every result is predictable.
const width = (font: string, text: string): number =>
  text.length * Number.parseFloat(/([\d.]+)px/.exec(font)?.[1] ?? "0");

beforeEach(() => {
  calls = [];
  forgetTextWidths();
  globals.OffscreenCanvas = class {
    getContext() {
      return {
        font: "",
        measureText(this: { font: string }, text: string) {
          calls.push(`${this.font}|${text}`);
          return { width: width(this.font, text) };
        },
      };
    }
  };
});

afterEach(() => {
  delete globals.OffscreenCanvas;
  forgetTextWidths();
});

const measurer = (family: string, mono?: string) => {
  const m = defaultMeasurer(family, mono);
  if (!m) throw new Error("the canvas stub was not picked up");
  return m;
};

describe("defaultMeasurer", () => {
  it("returns the canvas width for every style", () => {
    const m = measurer("Inter", "Mono");
    expect(m.width("abc", 10, 0)).toBe(30);
    expect(m.width("abc", 10, 1 | 2)).toBe(30);
    expect(m.width("abc", 10, 4)).toBe(30);
    expect(m.width("abc", 12, 8)).toBe(30);
    expect(calls).toEqual([
      "10px Inter|abc",
      "italic bold 10px Inter|abc",
      "10px Mono|abc",
    ]);
  });

  it("measures repeated text once", () => {
    const m = measurer("Inter");
    for (let i = 0; i < 5; i++) expect(m.width("hello", 14, 0)).toBe(70);
    expect(calls.length).toBe(1);
  });

  it("keeps a bounded number of font caches", () => {
    const m = measurer("Inter");
    expect(m.width("x", 1, 0)).toBe(1);
    for (let size = 2; size <= 65; size++)
      expect(m.width("x", size, 0)).toBe(size);
    calls = [];
    expect(m.width("x", 1, 0)).toBe(1);
    expect(calls).toEqual(["1px Inter|x"]);
  });

  it("keeps caching within the bound", () => {
    const m = measurer("Inter");
    for (let size = 1; size <= 64; size++) m.width("x", size, 0);
    calls = [];
    for (let size = 1; size <= 64; size++)
      expect(m.width("x", size, 0)).toBe(size);
    expect(calls.length).toBe(0);
  });
});
