# Hints

## General

- The Phobos documentation describes [`std.regex`][ref-phobos-regex].
- Write each pattern as a raw string, so that backslashes need no doubling.
- The [Ranges concept][concept-ranges] describes `map` and `array`, which also work on the matches.

## 1. Recognize a command

- One symbol ties a match to the start of the text.
- An option of `regex` ignores the case of letters.

## 2. Remove the emoji codes

- Replacing with an empty string removes the matches.

## 3. Check a phone number

- Brackets and the plus sign have special meanings.
- The pattern has to cover the whole of the text.

## 4. Find the web addresses

- A dot on its own matches any character.
- A group can be repeated.

## 5. Greet the user

- Two groups can capture the two names.
- The replacement can put them in a different order.

[concept-ranges]: https://exercism.org/tracks/d/concepts/ranges
[ref-phobos-regex]: https://dlang.org/phobos/std_regex.html
