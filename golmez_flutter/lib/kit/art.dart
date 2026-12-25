// The characters, copied by script from docs/specs/screens/kit.tex. Do not edit by
// hand: `drawArt` in tikz.dart reads them. Units are the size of a head.
// w = line width, r = corner radius, o = opacity, all in the same units.

const headsArt = [
  'fill[skB] (0,-0.05) ellipse (0.47 and 0.54);fill[hair] (-0.5,0.08) .. controls (-0.55,0.72) and (0.5,0.75) .. (0.5,0.08) .. controls (0.4,0.3) and (0.1,0.36) .. (-0.12,0.28) .. controls (-0.3,0.26) and (-0.4,0.2) .. cycle;',
  'fill[hair] (0,-0.08) ellipse (0.62 and 0.72);fill[skA] (0,-0.05) ellipse (0.47 and 0.54);fill[hair] (-0.48,0.0) .. controls (-0.5,0.66) and (0.5,0.66) .. (0.48,0.0) .. controls (0.36,0.32) and (0.06,0.36) .. (0,0.4) .. controls (-0.06,0.36) and (-0.36,0.32) .. cycle;fill[h400] (0.36,0.4) circle (0.1);',
  'fill[skC] (0,-0.05) ellipse (0.47 and 0.54);fill[hair] (-0.48,0.12) .. controls (-0.6,0.62) and (-0.1,0.98) .. (0.42,0.72) .. controls (0.6,0.5) and (0.5,0.2) .. (0.47,0.1) .. controls (0.4,0.34) and (-0.2,0.24) .. cycle;',
  'fill[skB] (0,-0.05) ellipse (0.47 and 0.54);fill[hair] (-0.47,-0.1) .. controls (-0.5,-0.85) and (0.5,-0.85) .. (0.47,-0.1) .. controls (0.3,-0.2) and (0.25,-0.16) .. (0,-0.16) .. controls (-0.25,-0.16) and (-0.3,-0.2) .. cycle;fill[h400] (-0.6,0.16) .. controls (-0.72,1.0) and (0.72,1.0) .. (0.6,0.16) .. controls (0.3,0.3) and (0.12,0.4) .. (0,0.52) .. controls (-0.12,0.4) and (-0.3,0.3) .. cycle;draw[h600,w=0.045] (0,0.52) .. controls (0.2,0.66) .. (0.52,0.62) (0,0.52) .. controls (-0.2,0.66) .. (-0.52,0.62);',
  'fill[j400] (0,-0.08) ellipse (0.66 and 0.76);fill[skA] (0,-0.08) ellipse (0.42 and 0.48);',
  'fill[skD] (0,-0.05) ellipse (0.47 and 0.54);fill[h400] (-0.5,0.2) .. controls (-0.52,0.82) and (0.52,0.82) .. (0.5,0.2) -- cycle;fill[h600,r=0.06] (-0.55,0.14) rectangle (0.78,0.25);',
  'fill[hair] (0,0.72) circle (0.23);fill[skC] (0,-0.05) ellipse (0.47 and 0.54);fill[hair] (-0.49,0.02) .. controls (-0.55,0.72) and (0.55,0.72) .. (0.49,0.02) .. controls (0.4,0.34) and (-0.4,0.34) .. cycle;fill[h400] (0,0.2) circle (0.05);',
  'fill[skA] (0,-0.05) ellipse (0.47 and 0.54);fill[hair] (0.4376,0.0961) circle (0.17);fill[hair] (0.4185,0.2698) circle (0.17);fill[hair] (0.327,0.421) circle (0.17);fill[hair] (0.179,0.5237) circle (0.17);fill[hair] (0.0,0.56) circle (0.17);fill[hair] (-0.179,0.5237) circle (0.17);fill[hair] (-0.327,0.421) circle (0.17);fill[hair] (-0.4185,0.2698) circle (0.17);fill[hair] (-0.4376,0.0961) circle (0.17);',
];
const mouthArt =
    'draw[tInk,w=0.055,cap] (-0.2,-0.3) .. controls (-0.08,-0.42) and (0.08,-0.42) .. (0.2,-0.3);';
const sayArt =
    'fill[tInk] (0,-0.36) ellipse (0.17 and 0.13);fill[j400] (0,-0.42) ellipse (0.09 and 0.05);';
const eyesArt =
    'fill[tInk] (-0.2,0) circle (0.055);fill[tInk] (0.2,0) circle (0.055);';
const posesArt = [
  'draw[fcs,w=0.17,cap] (-0.33,0.98) -- (-0.5,0.5) (0.33,0.98) -- (0.5,0.5);',
  'draw[fcs,w=0.17,cap] (-0.33,0.98) -- (-0.52,0.52) (0.33,0.95) -- (0.62,1.05);',
  'draw[fcs,w=0.17,cap] (-0.33,0.98) -- (-0.66,1.42) (0.33,0.98) -- (0.66,1.42);',
  'draw[fcs,w=0.17,cap] (-0.3,0.95) -- (0.1,0.92) (0.33,0.95) -- (0.78,0.98);',
];
const legsArt =
    'fill[n900,o=0.35] (0,0) ellipse (0.62 and 0.11); fill[j400,r=0.08] (-0.26,0.02) rectangle (-0.05,0.5) (0.05,0.02) rectangle (0.26,0.5);';
const bodyArt =
    'fill[fct] (-0.36,0.34) .. controls (-0.4,0.8) and (-0.38,1.1) .. (-0.2,1.14) -- (0.2,1.14) .. controls (0.38,1.1) and (0.4,0.8) .. (0.36,0.34) .. controls (0.1,0.26) and (-0.1,0.26) .. cycle; draw[c050,o=0.55,w=0.05] (0,1.1) -- (0,0.66);';
const owlArt =
    'fill[n900,o=0.35] (0,0) ellipse (0.9 and 0.13); fill[j400] (-0.72,1.1) .. controls (-0.95,0.2) and (-0.5,0) .. (0,0) .. controls (0.5,0) and (0.95,0.2) .. (0.72,1.1) -- (0.78,2.05) -- (0.42,1.8) .. controls (0.2,1.92) and (-0.2,1.92) .. (-0.42,1.8) -- (-0.78,2.05) -- cycle;fill[c100] (0,0.55) ellipse (0.42 and 0.5);draw[j200,w=0.05] (-0.24,0.75) .. controls (-0.16,0.66) .. (-0.08,0.75);draw[j200,w=0.05] (0.08,0.75) .. controls (0.16,0.66) .. (0.24,0.75);draw[j200,w=0.05] (-0.08,0.55) .. controls (0,0.46) .. (0.08,0.55);draw[j200,w=0.05] (-0.24,0.35) .. controls (-0.16,0.26) .. (-0.08,0.35);draw[j200,w=0.05] (0.08,0.35) .. controls (0.16,0.26) .. (0.24,0.35);fill[c050] (-0.31,1.38) circle (0.33);fill[n800] (-0.27,1.38) circle (0.15);fill[c050] (-0.22,1.44) circle (0.05);fill[c050] (0.31,1.38) circle (0.33);fill[n800] (0.27,1.38) circle (0.15);fill[c050] (0.22,1.44) circle (0.05);fill[h400] (-0.11,1.2) -- (0.11,1.2) -- (0,0.96) -- cycle;fill[n800] (-0.46,0.98) -- (0,0.86) -- (0.46,0.98) -- (0.2,0.6) -- (0,0.8) -- (-0.2,0.6) -- cycle;draw[h400,w=0.05] (0.31,1.38) circle (0.37);';
const totaArt =
    'fill[n900,o=0.35] (0,0) ellipse (0.9 and 0.13); fill[h400] (-0.6,1.1) .. controls (-0.7,0.2) and (-0.4,0) .. (0,0) .. controls (0.4,0) and (0.7,0.2) .. (0.6,1.1) .. controls (0.66,2.2) and (-0.66,2.2) .. cycle;fill[h600] (-0.6,1.0) .. controls (-0.85,0.5) and (-0.7,0.1) .. (-0.45,0.05) .. controls (-0.3,0.4) and (-0.35,0.8) .. cycle;fill[j400] (0,1.95) .. controls (-0.1,2.5) and (-0.4,2.4) .. (-0.42,2.25) .. controls (-0.3,2.2) .. (-0.22,1.9) -- cycle;fill[n800,r=0.06] (-0.46,1.32) rectangle (-0.02,1.58) (0.06,1.32) rectangle (0.5,1.58);draw[n800,w=0.07] (-0.1,1.5) -- (0.1,1.5);fill[j600] (-0.16,1.2) .. controls (0.25,1.3) and (0.35,0.95) .. (0.05,0.72) .. controls (-0.02,0.9) .. (-0.16,1.2);';
const monkeyArt =
    'fill[n900,o=0.35] (0,0) ellipse (0.8 and 0.11);draw[h800,w=0.16,cap] (0.45,0.3) .. controls (1.3,0.2) and (1.35,1.2) .. (0.95,1.25) .. controls (0.75,1.25) and (0.8,0.98) .. (0.98,1.02);fill[h800] (0,0.62) ellipse (0.52 and 0.62);fill[h200] (0,0.55) ellipse (0.32 and 0.42);fill[h800] (-0.24,0.08) ellipse (0.2 and 0.12) (0.24,0.08) ellipse (0.2 and 0.12);fill[h800] (-0.62,1.55) circle (0.22) (0.62,1.55) circle (0.22);fill[h200] (-0.62,1.55) circle (0.12) (0.62,1.55) circle (0.12);fill[h800] (0,1.6) circle (0.58);fill[h200] (-0.2,1.68) circle (0.26) (0.2,1.68) circle (0.26) (0,1.36) ellipse (0.36 and 0.26);fill[n800] (-0.18,1.68) circle (0.075) (0.18,1.68) circle (0.075) (-0.06,1.46) circle (0.03) (0.06,1.46) circle (0.03);draw[n800,w=0.055,cap] (-0.18,1.32) .. controls (-0.08,1.2) and (0.08,1.2) .. (0.18,1.32);';
const catArt =
    'fill[n900,o=0.35] (0,0) ellipse (0.7 and 0.1);draw[j200,w=0.17,cap] (-0.4,0.2) .. controls (-1.1,0.2) and (-1.0,1.0) .. (-0.75,1.1);fill[j200] (0,0.5) ellipse (0.46 and 0.52);fill[c050] (0,0.42) ellipse (0.24 and 0.32);fill[j200] (-0.18,0.07) ellipse (0.15 and 0.09) (0.18,0.07) ellipse (0.15 and 0.09);fill[j200] (-0.5,1.3) -- (-0.44,1.92) -- (-0.08,1.62) -- cycle (0.5,1.3) -- (0.44,1.92) -- (0.08,1.62) -- cycle;fill[j400] (-0.4,1.45) -- (-0.37,1.74) -- (-0.18,1.58) -- cycle (0.4,1.45) -- (0.37,1.74) -- (0.18,1.58) -- cycle;fill[j200] (0,1.25) ellipse (0.53 and 0.46);fill[n800] (-0.2,1.3) ellipse (0.07 and 0.1) (0.2,1.3) ellipse (0.07 and 0.1);fill[j600] (-0.05,1.14) -- (0.05,1.14) -- (0,1.07) -- cycle;draw[n800,w=0.045,cap] (0,1.07) .. controls (-0.03,0.98) .. (-0.12,0.98) (0,1.07) .. controls (0.03,0.98) .. (0.12,0.98) (-0.34,1.13) -- (-0.72,1.18) (-0.34,1.05) -- (-0.7,1.0) (0.34,1.13) -- (0.72,1.18) (0.34,1.05) -- (0.7,1.0);';
const crownArt =
    'fill[n900] (-0.62,-0.4) -- (-0.74,0.42) -- (-0.3,0.12) -- (0,0.66) -- (0.3,0.12) -- (0.74,0.42) -- (0.62,-0.4) -- cycle;fill[h400] (-0.5,-0.3) -- (-0.58,0.24) -- (-0.25,0) -- (0,0.46) -- (0.25,0) -- (0.58,0.24) -- (0.5,-0.3) -- cycle;fill[j400] (0,-0.12) circle (0.1);';
const micArt =
    'fill[n900,r=0.55] (-0.58,-0.3) rectangle (0.58,1.6);fill[accent,r=0.45] (-0.45,-0.18) rectangle (0.45,1.48);draw[n900,w=0.07] (-0.42,0.3) -- (0.42,0.3);draw[n900,w=0.07] (-0.42,0.65) -- (0.42,0.65);draw[n900,w=0.07] (-0.42,1.0) -- (0.42,1.0);draw[n900,w=0.2] (-0.85,0.4) .. controls (-0.85,-0.85) and (0.85,-0.85) .. (0.85,0.4) (0,-0.6) -- (0,-1.1) (-0.5,-1.1) -- (0.5,-1.1);';
