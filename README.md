# Kerala assembly constituencies - interactive map (2008 delimitation)

Run: double-click `start-map.bat`, or in this folder run

    python -m http.server 8000 --bind 127.0.0.1

then open http://localhost:8000/ (it must be served over http; opening `index.html` directly will not load the data).

## Files
- `index.html` - the whole app (Leaflet map, legend, search, detail card). Deep links work, e.g. `#m=pct_st&ac=17`.
- `data/kerala_ac_2008.geojson` - 140 constituencies used by the app (boundaries simplified to ~28 m, 1.2 MB).
- `vendor/leaflet/` - Leaflet 1.9.4, so the page itself works offline. Only the grey basemap tiles need internet (untick "Basemap" to go without).

The original 11 MB boundary file (`data/source/KLA_AC_2026.geojson`) is deliberately **not** in this repository; see the licence note below.

## Where the data comes from
- Boundaries: `KLA_2026_Review/KLA_AC_2026.geojson` in https://github.com/opendatakerala/kerala-assembly-map (OpenDataKerala community). Not an official Election Commission file. `data/kerala_ac_2008.geojson` is a simplified derivative of it (about 28 m tolerance, 268,877 to 58,919 vertices).
- Everything else (names, district, reservation, 2001 population, SC/ST, extents, Lok Sabha grouping) comes from the Election Commission of India's *Delimitation of Parliamentary and Assembly Constituencies Order, 2008* as reproduced in "Changing Face of Electoral India: Delimitation 2008" (Kerala: Papers 3-5, Table-A, Table-B), and is joined to the shapes by AC number (1-140). The source file's own attribute columns were incomplete and are not used.
- Reservation status follows Papers 3-5 (129 Chirayinkeezhu = SC, 133 Vattiyoorkavu = General), i.e. as corrected by the 2007 corrigendum.
- Boundaries are community-digitised and approximate. Another community file draws some borders differently (15 of the 140 constituencies differ by more than 15% in area), so do not use this map for legal or electoral purposes.

## Credits and licences
- Map library: [Leaflet](https://leafletjs.com/) 1.9.4, BSD-2-Clause (`vendor/leaflet/LICENSE`).
- Basemap tiles: Esri World Light Gray Base, (c) Esri, HERE, Garmin, OpenStreetMap contributors. Subject to Esri's terms of use.
- Boundary data: OpenDataKerala. **The upstream repository declares no licence**, so the boundary derivative in `data/` is shared here with credit but without any licence grant from the original authors. If you plan to reuse it, ask them to add a licence first.
- Code (`index.html`, `start-map.bat`): MIT, see `LICENSE`. This covers only those two files. It does not cover the boundary data in `data/` (see above) or the vendored Leaflet files, which keep their own licence.
