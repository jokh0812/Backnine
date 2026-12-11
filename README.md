# Back Nine

An original golf companion app: hole-by-hole scorecard for up to 4 players, a tap-to-measure hole map with club suggestions, round stats (fairways, greens in regulation, putts, penalties, scoring by par, handicap differential) and saved round history.

First course loaded: **Bayou Golf Course**, 2800 Ted Dudley Dr, Texas City, TX 77590 (par 72; Blue, White, Gold and Red tees). Card data from the course listing on GolfPass.

Single self-contained `index.html`; open it in any browser.

## Live GPS

Opened as its own page (GitHub Pages: https://jokh0812.github.io/backnine/), the Play tab switches to a satellite map of each hole with your live GPS distance to the front, middle and back of the green. Hole and green outlines load from OpenStreetMap when they exist; otherwise use **Move green pin** (tap the green on the map) or **Green is where I stand**, and the app remembers each pin. Add it to your home screen from Safari's Share menu to use it like an app.

Inside a Claude artifact, location is blocked, so the app falls back to the drawn hole map.
