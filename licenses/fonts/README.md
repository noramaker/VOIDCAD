# Embedded UI fonts

Source: [epaint_default_fonts 0.37.0 at the locked egui revision](https://github.com/storytold/egui/tree/c81dc5608eb54a4c3ab3894ac1bc4401a1c1befe/crates/epaint_default_fonts/fonts). These are font notices for VOIDCAD v0.1.0-alpha. Include this directory with the Windows distribution. No standalone fonts are shipped here.

| Embedded file | Attribution | Terms | SHA-256 of original font |
|---|---|---|---|
| Hack-Regular.ttf | Copyright (c) 2018 Source Foundry Authors / Copyright (c) 2003 by Bitstream, Inc. All Rights Reserved. DejaVu contributions are public domain. | [Hack-Regular.txt](Hack-Regular.txt) | 15f55cc0c85a2988d2b4b3a8cdb5d77fdfbaf319e1bb5309d725db9818fb7125 |
| NotoEmoji-Regular.ttf | Copyright 2013 Google Inc. All Rights Reserved. | [OFL.txt](OFL.txt) | 415dc6290378574135b64c808dc640c1df7531973290c4970c51fdeb849cb0c5 |
| Ubuntu-Light.ttf | Copyright 2011 Canonical Ltd. Licensed under the Ubuntu Font Licence 1.0 | [UFL.txt](UFL.txt) | 80307b8da7649aa4ee4d484b232140e3ce1ec0ca093073d3c53c8f5a5ced7a70 |
| egui-icons.ttf | Copyright (c) 2014 John Slegers (five-glyph subset) | [emoji-icon-font-mit-license.txt](emoji-icon-font-mit-license.txt) | 122806555c73df7cef55aa1d945289ae27fbc4dbbd31abbb4204ee0cda829cc8 |
| emoji-icon-font.ttf | Copyright (c) 2014 John Slegers | [emoji-icon-font-mit-license.txt](emoji-icon-font-mit-license.txt) | f426bec371f484646d002717e2c555a95cd5145e635d83a48bbef83f3abf18ca |

These five original byte sequences were verified in the existing Windows executable (SHA-256 d890a2da59ad34048b45d165ce6336af73bedc081690c6bf1b198b8058dc1416). Other builds may differ. For builds with optional craft-fonts input, include the matching copyright and licence files for every additional embedded font. Do not copy fonts from an operating system into the package without separate redistribution rights.
