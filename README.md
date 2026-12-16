# Five Days in Atlanta

Itinerary site for Mina x Keem, December 17 to 21, 2026.

- `index.html`: the whole site. It reads and writes picks, loves and visits in the Supabase project `five-days-in-atlanta`.
- `next.html`: a teaser for the next itinerary. The hero countdown links to it from December 21 on.
- `setup.sql`: the tables and access rules that project uses.

Hosted on Netlify, which redeploys on every push to `main`.
Mina's link is the site address. Keem's view is the same address with `?me=keem`.

To preview the countdown on another date, add `?today=YYYY-MM-DD` to either page's address.
