# Hints

## General

- The book *Programming in D* has a chapter about [bit operations][ref-book-bits].

## 1. Shift back the bits

- There are two right shifts, and one of them always brings in zeros.

## 2. Set some bits

- One operator gives a 1 where either of its values has a 1.

## 3. Flip specific bits

- Look for the operator that gives a 1 where exactly one of its values has a 1.

## 4. Clear specific bits

- Turn the mask over first, then keep the bits that both have.

## 5. Check a single bit

- Make a mask with only that bit set.
- Compare the result with 0.

[ref-book-bits]: https://ddili.org/ders/d.en/bit_operations.html
