set -euo pipefail

cd "$(dirname "$0")"

REGION="${REGION:-netherlands}"
REGION_URL="${REGION_URL:-"https://download.geofabrik.de/europe/$REGION-latest.osm.pbf"}"

mkdir -p data

if [ ! -f "data/$REGION.osm.pbf" ]; then
  echo ">> Downloading $REGION_URL"
  curl -L --fail --progress-bar -o data/$REGION.osm.pbf "$REGION_URL"
else
  echo ">> Using existing data/$REGION.osm.pbf"
fi
