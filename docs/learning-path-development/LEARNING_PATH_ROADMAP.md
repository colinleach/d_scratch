# D Track Learning Path Roadmap

This document is the plan for the D track's concepts and concept exercises.
It lists every planned concept in syllabus order, with what it teaches and which exercise teaches it.
It is a working document for maintainers, and is not shown on the Exercism website.

It is planned and built with Claude Code skills: `syllabus-design` writes and updates it, and `add-concept` and `add-concept-exercise` read it.

## Design principles

- **One concept per exercise**: each concept is taught by exactly one concept exercise, and each exercise teaches exactly one concept.
- **Prerequisites form a graph**: every concept except `basics` has one or more prerequisites, and each exercise must be solvable with its own concept plus those up its prerequisite chain.
- **DMD 2.113, druntime and Phobos**: everything must compile with the flags `dub test` uses, which make every warning and deprecation an error, and use nothing newer than the test runner's DMD 2.113.1, and no `dub` packages.
- **Idiomatic D**: the syllabus teaches D as Phobos writes it, with the garbage collector, slices, ranges and UFCS, not D written as C or Java.
  `@nogc`, manual memory management, `-betterC`, mixins, threads and file input and output are left out, or covered only in the `about.md` of a related concept.
- **Reuse existing Exercism stories** where they fit, and invent new stories only where none does.
  Julia and R come first; C#, Go and C++ where D's features are closer to theirs, and the Free Pascal, Fortran and Ballerina forks for adaptations already made.
- **Stubs compile**: every function the tests call is declared in the stub, with the body `assert(false, "Please implement the <name> function");`, so that a student can do the tasks one at a time (see `STATUS.md`).
  The tests stop at the first function not yet written, so the tasks come in the order a student does them.
- **Docs-only concepts**: a concept with no suitable exercise can be written without one, as reference docs to link to.
  Its **Concept Exercise** line says "None: docs only".
  No exercise can list it as a prerequisite, since no exercise teaches it, so its **Prerequisites** only suggest a reading order.

## Open questions

- **`conditionals` versus `numbers` (decided, 2026-12-20)**: the syllabus starts in a single line, `basics`, `booleans`, `numbers`, then `conditionals`, as on the Free Pascal, Ballerina and Fortran tracks, so that `cars-assemble` can use real arithmetic.
  The `numbers` exercise cannot use any branching.
- **Concepts that teach Phobos (decided, 2026-12-20)**: `type-conversion` (`std.conv`), `tuples` and `nullable` (`std.typecons`), `ranges` (`std.algorithm` and `std.range`), `regular-expressions` (`std.regex`), `randomness` (`std.random`) and `dates-times` (`std.datetime`) teach library modules rather than the language; the user chose to keep them all.
  Other concepts use small parts of Phobos where D programmers would, such as `std.string` in `strings` and `std.ascii` or `std.uni` in `chars`, each imported explicitly.
- **`compile-time` and `pointers` (provisional, 2026-12-20)**: docs only, since no existing story fits either.
  Either could get a new story, or be dropped; not yet decided.
- **Size (open)**: 39 exercises, a few more than Free Pascal's 33; none has been cut yet.
- **Templates before `templates`**: `to!int`, `assertThrown!Exception` and `Nullable!int` use the `!` of template arguments long before the `templates` concept.
  Concepts that need it say in a sentence that `!` passes a type (or other compile-time argument) to a function or type, and `templates` explains it properly.
- **UFCS before `ufcs`**: calls such as `s.strip()` read naturally, and Phobos examples use them everywhere.
  Before `ufcs`, docs and exemplars call free functions as `strip(s)`; whether `strings` should introduce the method-like form early is not yet decided.
- **Types in stubs (to decide per exercise)**: a test that builds a struct, or calls a method, does not compile unless the stub already declares the type.
  But writing the type is much of what `structs`, `classes`, `properties`, `inheritance` and `interfaces` teach.
  Record each exercise's choice in its **Note** below and its `.meta/design.md`, as the Free Pascal, Ballerina and Fortran tracks did.

## Concepts

A ✅ marks a concept whose docs and exercise both exist, or whose docs exist for a docs-only concept.

### `basics` ✅

- **Prerequisites**: None
- **Teaches**: The `module` line, functions with typed parameters and a return type, `return`, calling a function, the `int` type, `+`, `-` and `*`, local variables with a type or with `auto`, `enum` and `immutable` for named constants (in brief), `//`, `/* */` and `/+ +/` comments, and naming conventions (`camelCase`).
  `about.md` also covers `import`, `void main()` in programs beside modules, `unittest` blocks, and why the stub's `assert(false, ...)` line is there.
- **Concept Exercise**: *Lasagna* (`lasagna`, existing story, from `julia/lasagna`): compute preparation, remaining and total cooking times with simple functions.
- **Note**: The introduction explains in a sentence or two that the `unittest` blocks at the end of the file are the tests, which the student need not change, and that the stub's `assert(false, ...)` line is to be replaced.

### `booleans` ✅

- **Prerequisites**: `basics`
- **Teaches**: The `bool` type, `true` and `false`, `&&`, `||` and `!`, short-circuit evaluation, and precedence (`!` before `&&` before `||`).
- **Concept Exercise**: *Annalyn's Infiltration* (`annalyns-infiltration`, existing story, from `julia/annalyns-infiltration`): decide which rescue actions are possible from boolean flags.
- **Note**: No comparisons yet, so the tasks use only `bool` parameters.

### `numbers` ✅

- **Prerequisites**: `booleans`
- **Teaches**: `int` and `double` (with `long` and `float` in brief), number literals with `_` separators, `/` on integers truncating towards zero, `%`, mixed arithmetic converting `int` to `double`, `cast(int)` truncating, `std.math` (`floor`, `round`, `abs`, `^^`), `double.init` being `nan`, and comparison operators returning `bool`.
- **Concept Exercise**: *Currency Exchange* (`currency-exchange`, existing story, from `julia/currency-exchange`): work out exchanged values, numbers of bills and leftover amounts.
- **Note**: No branching yet. The tests compare `double` results with `isClose`.

### `conditionals` ✅

- **Prerequisites**: `numbers`
- **Teaches**: `if`, `else if` and `else`, blocks with `{ }`, comparisons combined with `&&` and `||`, and the conditional operator `? :`.
- **Concept Exercise**: *Cars, Assemble!* (`cars-assemble`, existing story, from `julia/cars-assemble`): compute success rates and production by speed band.

### `strings` ✅

- **Prerequisites**: `conditionals`
- **Teaches**: The `string` type as an immutable array of UTF-8 code units, string literals and escapes, `~` and `~=`, `.length`, indexing and slicing with `s[a .. b]` and `$`, `==` and `<` on strings, and `std.string` functions (`indexOf`, `strip`, `toUpper`, `toLower`, `startsWith`).
- **Concept Exercise**: *Log Levels* (`log-levels`, existing story, from `julia/log-levels`, adapted as on the Scheme, Ballerina and Free Pascal tracks): extract the level and message from log lines, and reformat them.

### `loops` ✅

- **Prerequisites**: `conditionals`
- **Teaches**: `while`, `do ... while`, `for`, `foreach` over a numeric range `a .. b`, `break` and `continue`, and `++`, `--`, `+=` and similar operators.
- **Concept Exercise**: *Interest is Interesting* (`interest-is-interesting`, existing story, from `csharp/interest-is-interesting`, as on the Fortran and Free Pascal tracks): compute interest rates, balances and the years needed to reach a target.

### `switch-statements` ✅

- **Prerequisites**: `strings`
- **Teaches**: `switch` on integers and strings, `case` with several values and case ranges (`case 2: .. case 9:`), `default`, the required `break` or `return` (no implicit fall-through), and `goto case` in brief.
- **Concept Exercise**: *Blackjack* (`blackjack`, existing story, from `r/blackjack`): value cards and decide the first move.
- **Note**: `final switch` belongs to `enums`.

### `chars` ✅

- **Prerequisites**: `strings`, `loops`
- **Teaches**: `char`, `wchar` and `dchar`, character literals, `foreach` over a string by `char` or by `dchar` (decoding UTF-8), character arithmetic, `std.ascii` and `std.uni` functions (`isDigit`, `isAlpha`, `isUpper`, `toUpper`), and building a string with `~=`.
- **Concept Exercise**: *Squeaky Clean* (`squeaky-clean`, existing story, from `julia/squeaky-clean`): clean up identifiers character by character, including a Greek-letter task that needs `dchar`.

### `arrays` ✅

- **Prerequisites**: `loops`
- **Teaches**: Dynamic arrays (`int[]`) and static arrays (`int[7]`), array literals, indexing from 0, `.length`, `foreach` with and without an index, `~` and `~=`, bounds checking, and `==` on arrays.
- **Concept Exercise**: *Bird Watcher* (`bird-watcher`, existing story, from `go/bird-watcher`): total and query a week of daily bird counts.

### `slices` ✅

- **Prerequisites**: `arrays`
- **Teaches**: Slicing with `a[i .. j]` and `$`, slices sharing memory with their array, `.dup` and `.idup`, appending possibly reallocating, inserting and removing elements by slicing and concatenation, and `std.algorithm`'s `remove` in brief.
- **Concept Exercise**: *Elyse's Enchantments* (`elyses-enchantments`, existing story, from `julia/elyses-enchantments`): manipulate a stack of cards held in an array.

### `functions` ✅

- **Prerequisites**: `arrays`, `strings`
- **Teaches**: `void` functions, parameter storage classes `ref`, `out`, `in` and `const`, how arrays and slices are passed, nested functions, and early `return`.
- **Concept Exercise**: *Lasagna Master* (`lasagna-master`, existing story, from `go/lasagna-master`): estimate preparation time, quantities and scaling for a recipe, returning several values through `out` parameters.

### `default-parameters` ✅

- **Prerequisites**: `functions`
- **Teaches**: Default argument values, which parameters can have them, and how calls leave them out.
- **Concept Exercise**: *Lilly's Lasagna Leftovers* (`lillys-lasagna-leftovers`, existing story, from `common-lisp/lillys-lasagna-leftovers`, as on the Fortran and Free Pascal tracks): plan oven times and portions with optional arguments.

### `ufcs` ✅

- **Prerequisites**: `functions`, `chars`
- **Teaches**: Uniform function call syntax: `x.f(y)` calling `f(x, y)`, leaving out empty parentheses, chaining calls into a pipeline, and when a member function takes precedence.
- **Concept Exercise**: *High School Sweetheart* (`high-school-sweetheart`, existing story, from `julia/high-school-sweetheart`, as `elixir` uses it for the pipe operator): clean up names, take initials, and put them in a heart, with chained calls.

### `enums` ✅

- **Prerequisites**: `switch-statements`
- **Teaches**: Named `enum` types, members and their base values, `.min`, `.max` and `.init`, converting to and from the base type, `final switch`, and `enum` manifest constants.
- **Concept Exercise**: *Logs, Logs, Logs!* (`logs-logs-logs`, existing story, from `csharp/logs-logs-logs`, as on the Ballerina and Free Pascal tracks): parse log levels into an enum, and convert them to codes.

### `structs` ✅

- **Prerequisites**: `functions`
- **Teaches**: `struct` declarations, fields with default values, struct literals and constructors, member functions, `this`, structs as value types copied on assignment and when passed, and `ref` to change a caller's struct.
- **Concept Exercise**: *Need for Speed* (`need-for-speed`, existing story, from `go/need-for-speed`): create a remote-controlled car and a track, drive the car, and check whether it can finish.

### `overloading` ✅

- **Prerequisites**: `structs`, `enums`, `default-parameters`
- **Teaches**: Overloading functions and member functions by parameter type and number, how a call is resolved, and ambiguity errors.
- **Concept Exercise**: *Wizards and Warriors 2* (`wizards-and-warriors-2`, existing story, from `csharp/wizards-and-warriors-2`): describe characters, destinations and travel methods with overloaded functions.

### `operator-overloading` ✅

- **Prerequisites**: `overloading`
- **Teaches**: `opBinary` and `opUnary` with a string template parameter, `opEquals`, `opCmp`, and `opOpAssign`, on structs.
- **Concept Exercise**: *Hyperia Forex* (`hyperia-forex`, existing story, from `csharp/hyperia-forex`, as on the Fortran and Free Pascal tracks): compare, add and scale currency amounts.
- **Note**: The `if (op == "+")` pattern needs `static if`, explained in a sentence here and properly in `compile-time`.

### `string-formatting` ✅

- **Prerequisites**: `strings`
- **Teaches**: `std.format`'s `format`, format specifiers (`%s`, `%d`, `%f` with width and precision, `%,d`), `std.conv.text`, and `writefln` in brief.
- **Concept Exercise**: *Party Robot* (`party-robot`, existing story, from `go/party-robot`): welcome guests and give directions with formatted strings.

### `type-conversion` ✅

- **Prerequisites**: `functions`
- **Teaches**: `std.conv.to` between numbers and strings, implicit conversions and their limits, `cast`, and checking input with `std.string.isNumeric`.
- **Concept Exercise**: *Lucky Numbers* (`lucky-numbers`, existing story, from `javascript/lucky-numbers`): turn arrays of digits into numbers, check palindromes, and validate input.
- **Note**: `ConvException` is mentioned in `about.md`; the exercise validates input without catching exceptions, which come later.

### `integer-types` ✅

- **Prerequisites**: `strings`
- **Teaches**: `byte`, `short`, `int`, `long` and their unsigned counterparts with their fixed sizes, `size_t`, `.min` and `.max`, silent overflow and wrapping, integer promotion, and `core.checkedint` in brief.
- **Concept Exercise**: *Hyperinflation Hits Hyperia* (`hyperinflation-hits-hyperia`, existing story, from `csharp/hyperinflation-hits-hyperia`, as on the Free Pascal track): show very large prices, and detect overflow.

### `bitwise-operations` ✅

- **Prerequisites**: `conditionals`
- **Teaches**: `&`, `|`, `^`, `~`, `<<`, `>>` and `>>>`, hexadecimal and binary literals, and setting, clearing, flipping and testing bits.
- **Concept Exercise**: *Secrets* (`secrets`, existing story, from `julia/secrets`): shift, set, flip and clear bits.

### `recursion` ✅

- **Prerequisites**: `conditionals`
- **Teaches**: Recursive functions, base cases, and deep recursion overflowing the stack.
- **Concept Exercise**: *Piper's Pie* (`pipers-pie`, existing story, from `elm/pipers-pie`, as on the Fortran, Ballerina and Free Pascal tracks): compute factorials, double factorials and more.

### `associative-arrays` ✅

- **Prerequisites**: `functions`
- **Teaches**: Built-in associative arrays (`int[string]`), literals, adding, changing and `remove`, `in` returning a pointer or `null`, `.get` with a default, `.keys`, `.values` and `.length`, `foreach` over keys and values, and their unspecified order.
- **Concept Exercise**: *Gross Store* (`gross-store`, existing story, from `go/gross-store`, as on the Free Pascal track): track units and a customer's bill in associative arrays.

### `tuples` ✅

- **Prerequisites**: `string-formatting`, `arrays`
- **Teaches**: `std.typecons.Tuple` and `tuple`, named fields, comparing tuples, returning several values, and unpacking with `.expand`.
- **Concept Exercise**: *Tisbury Treasure Hunt* (`tisbury-treasure-hunt`, existing story, from `julia/tisbury-treasure-hunt`): extract, format, match and combine coordinate records.

### `multi-dimensional-arrays` ✅

- **Prerequisites**: `slices`, `functions`
- **Teaches**: Arrays of arrays, jagged and rectangular, static two-dimensional arrays, allocating with `new int[][](rows, cols)`, nested `foreach`, and copying deeply.
- **Concept Exercise**: *Exercism Matrix* (`exercism-matrix`, existing story, from `julia/exercism-matrix`, as on the Fortran and Free Pascal tracks): build and transform a pixel logo.

### `higher-order-functions` ✅

- **Prerequisites**: `multi-dimensional-arrays`
- **Teaches**: Function pointers and delegates, function literals and lambdas (`x => x * 2`), closures capturing local variables, and passing and returning functions.
- **Concept Exercise**: *Cheese Club* (`cheese-club`, existing story, from `julia/cheese-club`, adapted as on the Scheme, Ballerina and Free Pascal tracks): classify customers and cheeses with functions passed as arguments.

### `ranges` ✅

- **Prerequisites**: `higher-order-functions`, `structs`, `ufcs`, `string-formatting`
- **Teaches**: Ranges as an idea (`empty`, `front`, `popFront`), lazy evaluation, `std.algorithm`'s `map`, `filter`, `sort`, `count`, `sum`, `minElement` and `canFind`, `std.range`'s `iota`, `.array` to make an array, and pipelines with UFCS.
- **Concept Exercise**: *Boutique Bookkeeping* (`boutique-bookkeeping`, existing story, from `factor/boutique-bookkeeping`): sort, filter, count, find the cheapest and total an inventory, and format price tags.

### `nullable` ✅

- **Prerequisites**: `string-formatting`, `structs`
- **Teaches**: `std.typecons.Nullable`, `isNull`, `get` and `get` with a default, `nullify`, and when `null` itself applies (class references, arrays and pointers).
- **Concept Exercise**: *Name Badges* (`name-badges`, existing story, from `julia/name-badges`): print badges for employees whose ID or department may be missing.

### `exceptions` ✅

- **Prerequisites**: `functions`, `string-formatting`, `switch-statements`
- **Teaches**: `throw new Exception(...)`, `try`, `catch` and `finally`, `Exception` beside `Error`, `std.exception.enforce`, standard exception classes such as `ConvException`, and `scope(exit)`, `scope(success)` and `scope(failure)`.
- **Concept Exercise**: *Calculator Conundrum* (`calculator-conundrum`, existing story, from `csharp/calculator-conundrum`, as on the Free Pascal track): calculate, throwing exceptions for bad operations, and catch division by zero.
- **Note**: Defining exception classes needs `classes`; `about.md` shows it as a forward link.

### `classes` ✅

- **Prerequisites**: `structs`, `exceptions`
- **Teaches**: `class` declarations, `new`, constructors, fields and methods, `private` and `public`, classes as reference types, `null` references, and the garbage collector.
- **Concept Exercise**: *Ellen's Alien Game* (`ellens-alien-game`, existing story, from `cpp/ellens-alien-game`, as on the Fortran and Free Pascal tracks): model aliens that can be hit, teleport and collide.

### `properties` ✅

- **Prerequisites**: `classes`
- **Teaches**: Getter and setter functions called with property syntax, `@property` in brief, read-only properties, and validation in setters.
- **Concept Exercise**: *Weighing Machine* (`weighing-machine`, existing story, from `csharp/weighing-machine`, as on the Free Pascal track): model a weighing machine with a precision, a weight and a tare adjustment.

### `inheritance` ✅

- **Prerequisites**: `classes`
- **Teaches**: Subclasses, `override`, `super`, `abstract` classes and methods, `final`, `protected`, and casting down with `cast`.
- **Concept Exercise**: *Wizards and Warriors* (`wizards-and-warriors`, existing story, from `csharp/wizards-and-warriors`, as on the Fortran and Free Pascal tracks): model two kinds of character that fight differently.

### `interfaces` ✅

- **Prerequisites**: `inheritance`, `slices`
- **Teaches**: `interface` declarations, classes implementing several interfaces, interface references, and `opCmp` for ordering.
- **Concept Exercise**: *Remote Control Competition* (`remote-control-competition`, existing story, from `csharp/remote-control-competition`): drive different cars on one test track, and rank them.
- **Note**: Docs only on Free Pascal because of reference counting; D's interfaces have no such problem.

### `templates` ✅

- **Prerequisites**: `overloading`
- **Teaches**: Function and struct templates, template parameters and `!`, deduction of template arguments, template constraints with `if`, and `std.traits` in brief.
- **Concept Exercise**: *Treasure Chest* (`treasure-chest`, existing story, from `elm/treasure-chest`, as `julia` teaches parametric types): keep a treasure of any type behind a password.

### `immutability` ✅

- **Prerequisites**: `classes`, `associative-arrays`
- **Teaches**: `const` and `immutable` and how they differ, transitivity, `const` member functions, `immutable` data shared freely, and `enum` beside `immutable` for constants.
- **Concept Exercise**: *Authentication System* (`authentication-system`, existing story, from `csharp/authentication-system`): make an authentication system's data impossible to change.
- **Note**: The tests check that changes fail to compile, with `static assert(!__traits(compiles, ...))`.

### `contracts` ✅

- **Prerequisites**: `structs`, `exceptions`
- **Teaches**: `in` and `out` contracts, `invariant` blocks, `assert` and `AssertError`, and contracts compared with exceptions.
- **Concept Exercise**: *Safety Harness* (`safety-harness`, existing story, from `sather/safety-harness`): rig a climbing harness, and enforce its rating.

### `regular-expressions` ✅

- **Prerequisites**: `ranges`
- **Teaches**: `std.regex`: `regex` and `ctRegex` in brief, `matchFirst` and `matchAll`, captures, `replaceAll`, and `split`.
- **Concept Exercise**: *Regular Chatbot* (`regular-chatbot`, existing story, from `julia/regular-chatbot`, as on the Free Pascal track): check commands and phone numbers, remove emojis, and extract information.

### `randomness` ✅

- **Prerequisites**: `functions`, `slices`, `string-formatting`
- **Teaches**: `std.random`: `uniform`, `choice`, `randomShuffle`, seeds and `Random` generators.
- **Concept Exercise**: *Captain's Log* (`captains-log`, existing story, from `julia/captains-log`, as on the Free Pascal track): generate random planets, registry numbers and stardates.

### `dates-times` ✅

- **Prerequisites**: `exceptions`
- **Teaches**: `std.datetime`: `Date`, `DateTime`, `TimeOfDay` and `SysTime`, `Duration` and `dur`, parsing ISO strings, comparing, and formatting by fields.
- **Concept Exercise**: *Booking up for Beauty* (`booking-up-for-beauty`, existing story, from `julia/booking-up-for-beauty`, adapted as on the Ballerina and Free Pascal tracks): parse appointment dates, and describe them.

### `compile-time` ✅

- **Prerequisites**: `templates`
- **Teaches**: Compile-time function evaluation, `enum` values computed at compile time, `static if`, `static assert`, `static foreach`, and `__traits` in brief.
- **Concept Exercise**: None: docs only

### `pointers` ✅

- **Prerequisites**: `structs`
- **Teaches**: Pointers with `&` and `*`, `null`, `.` on a pointer to a struct, `new` for a struct, and why `ref`, slices and classes make pointers rare in D.
- **Concept Exercise**: None: docs only
