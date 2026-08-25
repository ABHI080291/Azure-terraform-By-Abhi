# 06 — `count` and `for_each`

Use `for_each` for stable, meaningful instance keys. Use `count` when integer addressing is natural and the list will not be reordered. Removing an element in the middle of a `count` list can shift addresses and cause unexpected replacements.
