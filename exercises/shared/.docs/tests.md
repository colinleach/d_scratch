# Tests

You can run the tests by running the following command in the exercise's directory:

```bash
dub test
```

The tests are at the end of the file with your solution.
They stop at the first one that fails, and the message gives its line number.

## Concept exercises

Every test is enabled.
Do the tasks in order: the tests stop at the first function that you have not written yet, with a message that names it.

## Practice exercises

Only the first test is enabled to start with, so that you can solve the exercise one test at a time:

1. Write just enough code for the first test to compile and pass.
2. Enable the next test, by moving this line past it:

   ```d
   static if (allTestsEnabled)
   ```

3. Change your code until that test passes too, tidy it up, and go on to the next one.

To enable every test at once, change `allTestsEnabled` to 1.
When you submit your solution, the website always runs all the tests.

Try to use the facilities of D and its standard library in preference to writing your own.
