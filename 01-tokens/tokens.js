/*
 * OGeez V3 — Design Tokens (JS mirror of tokens.css)
 * v3.0.0 · 2026-05-10 · Restraint-aligned reset
 */

export const ogeezTokens = {
  color: {
    // V3 placeholder palette (pending designer pass)
    paper: "#FAF7F2",
    ink: "#0A0A0A",
    neutralWarm: "#B8B0A8",
    neutralCool: "#4A4842",
    signal: "#5A6B4A",
    refuse: "#8B2E2E",
    // Archived V2 palette (legal reference only — never deploy in V3)
    archivedElectricGreen: "#33EB05",
    archivedElectricUltramarine: "#3349EB",
    archivedEpink: "#E602BB",
    // Mouth library (technical asset, deployed sparingly per V3)
    mouth: [
      "#33EB05",
      "#000000",
      "#F59A1F",
      "#E602BB",
      "#28D9A8",
      "#1FBDFF",
      "#C4B560",
      "#3349EB",
      "#FFD500",
      "#F5BEB7",
      "#E8D6A0",
      "#BFBFBF"
    ],
    // Fixed mouth accents (NEVER change with lip color)
    toothMagenta: "#E602BB",
    tongueRed: "#E33A1F",
    voidBlack: "#000000",
    teethWhite: "#FFFFFF"
  },
  context: {
    house:               { bg: "#FAF7F2", fg: "#0A0A0A", emphasis: "#0A0A0A", accent: "#5A6B4A" },
    houseDark:           { bg: "#0A0A0A", fg: "#FAF7F2", emphasis: "#FAF7F2", accent: "#5A6B4A" },
    film:                { bg: "#000000", fg: "#FFFFFF", emphasis: "#FFFFFF", accent: "#FFFFFF" },
    oncameraCorporate:   { bg: "#F5F1EA", fg: "#000000", emphasis: "#000000", accent: "#7A6A55" },
    oncameraConsumer:    { bg: "#FFFFFF", fg: "#000000", emphasis: "#FF3D2E", accent: "#FFD500" },
    oncameraHeritage: