---
name: plan-and-book-travel
description: Plan and book a trip with the SearchSpot tools — find hotels, flights, places, tours and weather with live prices, keep the plan as a SearchSpot trip, and hand the traveller to SearchSpot checkout. Use when someone asks to plan a trip, compare hotels or flights for dates, watch a price, set a trip reminder, or book travel through SearchSpot.
---

# Plan and book travel with SearchSpot

The SearchSpot connector acts on the signed-in traveller's own SearchSpot account. Everything
it saves — trips, price watches, reminders, the cart — is the same account they see on
searchspot.ai and in the SearchSpot app.

## Gather the essentials first

Live prices depend on facts only the traveller knows. Before searching for prices, make sure
you have:

- **Where** — a city, neighbourhood, landmark or address (hotels), or the departure and arrival
  places (flights).
- **When** — check-in and check-out dates, or the departure date. Use ISO dates (`2026-05-01`).
- **Who** — adults, and children with their ages if any.
- **Nationality of the lead guest** for hotels (ISO country code, e.g. `US`): live hotel prices
  depend on it.

Ask for anything missing in one short question rather than guessing. Without dates, hotel
prices come back as estimates — say so when you show them.

## Find options

| The traveller wants | Tool | Notes |
|---|---|---|
| Hotels in a place | `search_hotels` | Pass what they care about as `query` (e.g. "quiet, walkable, pool"). Prices are totals for the whole stay. |
| Rooms and live rates for one hotel | `get_hotel_rooms` | Each room slot carries the `identityKernel` the cart needs. |
| Flights | `search_flights` | One-way; for a return trip search each direction. Cheapest first. |
| A fresh fare before booking | `quote_flights` | Pass the offers' `identityKernel`s unchanged. |
| Places to see, eat or stay | `search_places`, `get_place` | Slugs are stable SearchSpot identifiers. |
| Tickets and tours at a place | `get_place_experiences` | |
| Weather for the dates | `get_weather` | Up to 31 days; forecast near the date, climate history further out. |
| Open-ended planning or research | `ask_searchspot` | SearchSpot's own trip planner. If it answers `NEEDS_INPUT`, put its questions to the traveller and call again with the same `conversationId`. If it answers `RUNNING`, fetch the answer with `get_agent_run`. |

Show a few strong options with the facts that decide between them — total price and currency,
dates, rating, location, cancellation terms when the result has them — rather than every result.
Never invent a price, availability or policy that a tool did not return.

## Keep the plan

- `list_trips` / `get_trip` to see what the traveller already has; `create_trip` to start one.
- `create_price_watch` to alert them when a hotel, flight or activity drops to a price they name.
- `create_reminder` for things like "check in online 24 hours before" — a local time plus an
  IANA time zone (e.g. `Europe/Lisbon`).
- Deleting a trip, a watch or a reminder cannot be undone: confirm with the traveller first.

## Book

1. `add_to_cart` with the `identityKernel` from `get_hotel_rooms` or `search_flights`.
2. `review_cart` prices everything live and lists anything that still blocks booking an item.
   Tell the traveller about price changes or blockers before going on.
3. `book` returns the SearchSpot checkout link. Share it: the traveller confirms traveller
   details and pays on searchspot.ai. Nothing is charged inside the conversation.

## When a tool returns an error

Tool errors say what went wrong and what to change — a bad date, an unknown trip, a used-up
allowance. Fix the argument and retry, or tell the traveller plainly. If their SearchSpot plan
does not include something, say so; do not promise it will work.
