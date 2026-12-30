# Boring Business Finder — Queensland licence supply

Live: https://ax4consultants-lab.github.io/ax4-s1-boring-business-finder/

A one-page supply census of licensed building contractors in Queensland by postcode and trade,
built from the public QBCC licensed contractors register (data.qld.gov.au, 227,704 rows, 208,261 with
a business address → 496 postcodes, 164 licence classes).

Why: Startup Ideas Podcast ep 142 ("My n8n AI agent scrapes Google Maps and makes $$$", 19 Sep 2025)
validates boring local-business niches by counting providers, reading review volume/velocity and
sentiment, and looking for opening-hours gaps. Provider count is already a public record in Australia
— this page is that leg, without the scrape.

Part of the loop: AX4 OSINT, 31 Dec 2026. See also: https://ax4consultants-lab.github.io/ax4-s1-leadgen-math/

Notes:
- Postcode is parsed from the licensee's business address; some address tails are ambiguous, so the
  suburb label is indicative only.
- Suspended (13,906) and cancelled (5,537) rows have no address in the export → class-level only.
- SA occupational register is 2018 vintage and largely lacks postcodes, so not included.
- Data is inlined in `index.html` (no external calls). Public licence data only, no contact details.
