# Hints

## General

- The book *Programming in D* has a chapter about [logical expressions][ref-book-logical-expressions].
- Each function can return the value of a single logical expression, built from its parameters.
- The [Basics concept][concept-basics] shows how a function returns the value of an expression.

## 1. Check if a fast attack can be made

- The attack is possible when the knight is *not* awake.
- One [logical operator][ref-book-logical-expressions] turns a value into its opposite.

## 2. Check if the group can be spied upon

- It is enough for any one of the three to be awake.
- Think about which operator needs only one of its sides to be true.

## 3. Check if the prisoner can be signaled

- There are two conditions, and both of them must hold.
- One of the conditions is about someone *not* being awake.

## 4. Check if the prisoner can be freed

- There are two ways to succeed, with the dog and without it, and either one is enough.
- Write down what each way needs, then combine the two.
- Parentheses make clear which conditions belong together.

[concept-basics]: https://exercism.org/tracks/d/concepts/basics
[ref-book-logical-expressions]: https://ddili.org/ders/d.en/logical_expressions.html
