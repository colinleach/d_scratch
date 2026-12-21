# Instructions

In this exercise you are going to help high school sweethearts declare their love on social media, by putting their initials between two hearts:

```text
❤ J. K.  +  M. B. ❤
```

Names may contain letters with accents, such as `É`.
Each task builds on the ones before it, so look for chances to chain the calls.

## 1. Clean up a name

Complete the `cleanUpName` function, which takes a `string`, `name`.
It returns, as a `string`, the name with every hyphen, `-`, replaced by a space, and with no white space at either end.

```d
cleanUpName("Jane-Ann") // => "Jane Ann"
```

## 2. Get the first letter of a name

Complete the `firstLetter` function, which takes a `string`, `name`.
It returns, as a `string`, the first letter of the cleaned up name, with its case unchanged.
The name always has at least one letter.

```d
firstLetter("Jane")  // => "J"
firstLetter("Élise") // => "É"
```

## 3. Format the first letter as an initial

Complete the `initial` function, which takes a `string`, `name`.
It returns, as a `string`, the first letter of the name, as a capital, followed by a dot.

```d
initial("robert") // => "R."
```

## 4. Get the initials of a full name

Complete the `initials` function, which takes a `string`, `fullName`, holding a first name and a last name with one space between them.
It returns, as a `string`, the initials of both names, with a space between them.

```d
initials("Lance Green") // => "L. G."
```

## 5. Put the initials inside the hearts

Complete the `couple` function, which takes two `string` parameters, `fullName1` and `fullName2`, each a full name as in task 4.
It returns, as a `string`, the initials of both people between two hearts, `❤`, with a plus sign between the people.
There is one space after the first heart and before the last one, and two spaces on each side of the plus sign.

```d
couple("Blake Miller", "Riley Lewis") // => "❤ B. M.  +  R. L. ❤"
```
