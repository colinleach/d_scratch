# Hints

## General

- The book *Programming in D* has a chapter about [function overloading][ref-book-overloading].
- Several functions can have the same name, as long as their parameters differ.

## 1. Describe a character

- Join the parts of the text, as in the [Strings concept][concept-strings].
- Only the end of the sentence depends on the hit points.

## 2. Describe a destination

- This is a second function with the same name, taking a different type.

## 3. Describe the travel method

- Choose by the member of the enum, as in the [Enums concept][concept-enums].

## 4. Describe a journey

- The three functions that you have written already give the three sentences.

## 5. Make walking the usual way

- Another overload can call the one from task 4.
- A [default parameter][concept-default-parameters] would also work.

## 6. Heal a character

- Member functions go inside the braces of the struct.
- After adding the points, check whether there are too many.

[concept-default-parameters]: https://exercism.org/tracks/d/concepts/default-parameters
[concept-enums]: https://exercism.org/tracks/d/concepts/enums
[concept-strings]: https://exercism.org/tracks/d/concepts/strings
[ref-book-overloading]: https://ddili.org/ders/d.en/function_overloading.html
