# Mithran-diff

A fan-made grey wizard custom pet for Codex, originally Gandalf-inspired.

Mithran-diff is a custom animated Codex pet packaged as a `pet.json` manifest plus a `spritesheet.webp` atlas.

![Mithran-diff pet preview](assets/preview.png)

<details>
<summary>View full animation contact sheet</summary>

![Mithran-diff contact sheet](qa/contact-sheet.png)

</details>

This repo contains the installable pet package, a visual QA contact sheet, and the base prompt used to create the pet.

## Install

Copy the `pet/` package contents into your Codex pets directory:

```sh
mkdir -p ~/.codex/pets/mithran-diff
cp pet/pet.json ~/.codex/pets/mithran-diff/pet.json
cp pet/spritesheet.webp ~/.codex/pets/mithran-diff/spritesheet.webp
```

Or run:

```sh
./install.sh
```

Then restart or refresh Codex so it picks up the custom pet.

## Contents

- `pet/pet.json` - Codex pet manifest.
- `pet/spritesheet.webp` - Final 1536x1872 pet atlas.
- `assets/preview.png` - Small preview image for README display.
- `assets/repository-image.png` - Wide repository/social preview image.
- `qa/contact-sheet.png` - Visual review sheet for all animation rows.
- `source/prompts/base-pet.md` - Base prompt used to create the pet's canonical look.

## Contact Sheet

`qa/contact-sheet.png` is not loaded by Codex at runtime. It is a human-readable QA artifact that lays out every animation row and frame from the spritesheet with row labels.

Use it to quickly inspect the pet without opening the atlas by hand:

- Confirm each animation row is present and has the expected number of frames.
- Check that the pet identity stays consistent across states.
- Verify directional rows such as `running-left` and `running-right` read correctly.
- Spot obvious issues such as cropped poses, blank frames, wrong row order, or visual drift.

## Animation Rows

The spritesheet follows the Codex pet atlas layout:

| Row | State |
| --- | --- |
| 0 | idle |
| 1 | running-right |
| 2 | running-left |
| 3 | waving |
| 4 | jumping |
| 5 | failed |
| 6 | waiting |
| 7 | running |
| 8 | review |

The directional run rows were swapped after runtime testing so dragging left/right reads correctly in Codex.

## IP Notice

Mithran-diff is an unofficial fan-made grey wizard pet, originally Gandalf-inspired. The Lord of the Rings and related names or marks belong to their respective rights holders. This repo is not affiliated with, endorsed by, or sponsored by those rights holders.

The included license applies only to the original repo packaging, prompts, metadata, and generated assets to the extent the author can license them. It does not grant rights in any third-party intellectual property.
