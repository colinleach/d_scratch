# Instructions

In this exercise you will write some functions to help a developer clean up the names of identifiers, such as the names of variables.

In the first four tasks you will write functions that each look at a single character.
In the last task you will use them to clean a whole identifier.

An identifier can contain any Unicode character, including accented letters, Greek letters and emojis, so each character is a `dchar`.

## 1. Replace hyphens with underscores

Complete the `replaceHyphen` function, which takes a character, `c`, a `dchar`.
It returns, as a `dchar`, an underscore if `c` is a hyphen, and otherwise `c` itself.

```d
replaceHyphen('-') // => '_'
replaceHyphen('a') // => 'a'
```

## 2. Find the characters to omit

Complete the `shouldOmit` function, which takes a character, `c`, a `dchar`.
It returns `true`, as a `bool`, if `c` is white space, such as a space or a tab, or a digit from `0` to `9`.
Otherwise it returns `false`.

```d
shouldOmit('7') // => true
shouldOmit('a') // => false
```

## 3. Convert camelCase to kebab-case

In camelCase, a new word starts with a capital letter; in kebab-case, the words are separated by hyphens.

Complete the `toKebabCase` function, which takes a character, `c`, a `dchar`, and returns a `string`.
For a capital letter of any alphabet, the string is a hyphen followed by the small form of the letter.
For any other character, the string holds just that character.

```d
toKebabCase('D') // => "-d"
toKebabCase('d') // => "d"
```

## 4. Find the Greek lower case letters

Complete the `isGreekLower` function, which takes a character, `c`, a `dchar`.
It returns `true`, as a `bool`, if `c` is one of the small Greek letters from `'α'` to `'ω'`, and otherwise `false`.

```d
isGreekLower('β') // => true
isGreekLower('b') // => false
```

## 5. Clean an identifier

Complete the `clean` function, which takes a `string`, `identifier`, and returns the cleaned identifier, as a `string`.
It applies these rules to each character:

- white space and digits are left out;
- a small Greek letter becomes a question mark, `?`;
- a hyphen becomes an underscore;
- a capital letter becomes a hyphen followed by the small letter;
- any other character stays as it is.

The hyphens added for capital letters are not replaced by underscores.
In the same way, the small letter made from a Greek capital is not replaced by a question mark.
An empty identifier gives an empty string.

```d
clean("  a2b Cd-ω😀  ") // => "ab-cd_?😀"
```
