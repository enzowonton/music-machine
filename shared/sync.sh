#!/bin/sh
# copies the shared tabs into everyone's sketch. run after editing anything in shared/
cd "$(dirname "$0")/.." || exit 1
for d in instruments/*/*_sketch; do cp shared/look.pde shared/board.pde shared/sound.pde "$d"/; done
