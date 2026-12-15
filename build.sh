#!/usr/bin/env bash
set -euo pipefail

# generate svg and themerc with bloom
bloom build assets/template -o assets

# render assets
(
  cd assets
  bash ./render-assets.sh
)

# copy to respective folder
rm -rf dist

for color in '' '-moon' '-dawn'; do
  for screen in '' '-hdpi' '-xhdpi'; do
    theme_dir="dist/rose-pine${color}${screen}/xfwm4"
    mkdir -p "$theme_dir"

    cp "assets/assets-rose-pine${color}${screen}"/*.png "$theme_dir/"
    cp "assets/rose-pine${color}" "$theme_dir/themerc"
  done
done

echo "Build complete"