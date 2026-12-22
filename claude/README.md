![SearchSpot](assets/logo.svg)

# SearchSpot for Claude

Plan and book trips with [SearchSpot](https://www.searchspot.ai) from Claude. Ask for hotels,
flights, places, tours and weather with live prices; keep the plan as a SearchSpot trip with price
watches and reminders; and when you are ready, Claude hands you a link to SearchSpot checkout to
confirm traveller details and pay. Everything Claude saves is in your own SearchSpot account, on
the web and in the SearchSpot app.

## What's in the plugin

| Part | What it does |
|---|---|
| `.mcp.json` | Connects Claude to the SearchSpot MCP server at `https://api.searchspot.ai/api/mcp` (Streamable HTTP). |
| `skills/plan-and-book-travel` | Teaches Claude the planning flow: what to ask before pricing, which tool answers what, and how booking hands off to checkout. |

## Setup

1. Install the plugin from the Claude plugin directory, or in Claude Code:
   `/plugin install searchspot --marketplace searchspot/searchspot-plugins`.
2. The first time Claude calls a SearchSpot tool you are asked to sign in. Sign in (or sign up)
   with your SearchSpot account; Claude receives an access token for that account only.
3. Ask away — for example:
   - "Find a quiet boutique hotel in Lisbon for 12–16 May for two adults, under $200 a night."
   - "Cheapest non-stop flight from Delhi to Goa on 3 March."
   - "Watch the price of the Alfama hotel on my Lisbon trip and tell me if it drops below €700."

You can also connect without the plugin: add `https://api.searchspot.ai/api/mcp` as a custom
connector in Claude's settings.

## Tools

Read-only: `search_hotels`, `get_hotel_rooms`, `search_flights`, `quote_flights`,
`search_places`, `get_place`, `get_place_experiences`, `get_weather`, `list_trips`, `get_trip`,
`list_price_watches`, `list_reminders`, `get_cart`, `review_cart`, `get_agent_run`, `whoami`.

Write: `create_trip`, `create_price_watch`, `create_reminder`, `book` (returns the checkout
link; charges nothing).

Destructive (Claude asks before running): `delete_trip`, `delete_price_watch`, `update_reminder`,
`delete_reminder`, `remove_from_cart`, `add_to_cart` (replaces an item already in the cart),
`ask_searchspot` (SearchSpot's trip planner, which can change your trips and cart).

## What the tools can change

They can create, update and delete your trips, price watches and reminders, and add or remove cart
items. Deleting a trip also deletes its price watches and reminders. SearchSpot sends you the
alerts and reminders you set. When you ask for something that needs a person, the trip planner can
pass your request to SearchSpot's concierge team, who may contact a hotel or other vendor for you.
The tools take no payment: you pay on searchspot.ai.

## What the plugin runs, sends and fetches

- It runs nothing on your machine: no hooks, scripts or local servers.
- It connects to one server, `https://api.searchspot.ai/api/mcp`, operated by SearchSpot.
- Sign-in is OAuth through SearchSpot's identity provider at `https://clerk.searchspot.ai`
  (scopes `openid profile email`).
- Each tool call sends that tool's arguments (for example a destination and dates) to SearchSpot.
  It does not send your conversation, other connectors' data or files.
- Payment never happens in Claude. `book` returns a link to SearchSpot checkout on
  searchspot.ai.

## Usage limits

Tool calls count against your SearchSpot plan's allowance, like actions in the SearchSpot app.
`ask_searchspot` counts as one chat message. When an allowance is used up, the tool says when it
resets.

## Privacy

SearchSpot's [privacy policy](https://www.searchspot.ai/privacy-policy) covers what we collect,
why, who we share it with, how long we keep it and how to delete it. In short: we receive the
arguments of the tools Claude calls and store what you ask us to keep (trips, watches,
reminders, cart). Hotel and flight searches are priced with our travel suppliers, who receive
only what a search needs (destination, dates, guests, lead-guest nationality).

## Support

Questions or problems: [searchspot.ai/contact-us](https://www.searchspot.ai/contact-us).
Terms: [searchspot.ai/terms-of-service](https://www.searchspot.ai/terms-of-service).

## License

MIT — see [LICENSE](LICENSE).
