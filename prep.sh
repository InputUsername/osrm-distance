set -euo pipefail

IMAGE="${OSRM_IMAGE:-osrm/osrm-backend:v5.25.0}"

for file in $(ls data/*.osm.pbf); do
  region=$(basename "$file" | cut -d '.' -f 1)

  for entry in foot; do
    echo ">> Processing $region/$entry"

    dir="data/$region/$entry"

    mkdir -p "$dir"
    ln -f "$file" "$dir/region.osm.pbf"

    docker run --rm -v "$PWD/$dir:/data" "$IMAGE" osrm-extract   -p "/opt/$entry.lua" /data/region.osm.pbf
    docker run --rm -v "$PWD/$dir:/data" "$IMAGE" osrm-partition /data/region.osrm
    docker run --rm -v "$PWD/$dir:/data" "$IMAGE" osrm-customize /data/region.osrm

    rm -f "$dir/region.osm.pbf"
  done
done
