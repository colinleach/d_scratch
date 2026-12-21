# Concept tree for the D syllabus

Each box is a concept exercise, and each arrow is labelled with the concept that the exercise it points to teaches.
An arrow comes from a prerequisite concept's exercise.
Arrows implied by a longer path are left out: if C needs A and B, and B already needs A, only the arrow from B is drawn.

Green boxes have the concept and its exercise written; white boxes are still planned.

The diagram is generated from `LEARNING_PATH_ROADMAP.md`, which is the source of truth, by the `flowchart` Claude Code skill.
Don't edit it by hand.

Docs-only concepts have no exercise, so they don't appear, and arrows from them are left out: `compile-time`, `pointers`.

```mermaid
graph TD

start(("Start")) -->|basics| basics["lasagna"]
style basics fill:#0f0

basics -->|booleans| booleans["annalyns-infiltration"]
style booleans fill:#0f0

booleans -->|numbers| numbers["currency-exchange"]
style numbers fill:#0f0

numbers -->|conditionals| conditionals["cars-assemble"]
style conditionals fill:#0f0

conditionals -->|strings| strings["log-levels"]
style strings fill:#0f0

conditionals -->|loops| loops["interest-is-interesting"]
style loops fill:#0f0

strings -->|switch-statements| switch-statements["blackjack"]
style switch-statements fill:#0f0

strings -->|chars| chars["squeaky-clean"]
loops -->|chars| chars["squeaky-clean"]
style chars fill:#0f0

loops -->|arrays| arrays["bird-watcher"]
style arrays fill:#0f0

arrays -->|slices| slices["elyses-enchantments"]
style slices fill:#0f0

arrays -->|functions| functions["lasagna-master"]
strings -->|functions| functions["lasagna-master"]
style functions fill:#0f0

functions -->|default-parameters| default-parameters["lillys-lasagna-leftovers"]
style default-parameters fill:#0f0

functions -->|ufcs| ufcs["high-school-sweetheart"]
chars -->|ufcs| ufcs["high-school-sweetheart"]
style ufcs fill:#0f0

switch-statements -->|enums| enums["logs-logs-logs"]
style enums fill:#0f0

functions -->|structs| structs["need-for-speed"]
style structs fill:#0f0

structs -->|overloading| overloading["wizards-and-warriors-2"]
enums -->|overloading| overloading["wizards-and-warriors-2"]
default-parameters -->|overloading| overloading["wizards-and-warriors-2"]
style overloading fill:#0f0

overloading -->|operator-overloading| operator-overloading["hyperia-forex"]
style operator-overloading fill:#0f0

strings -->|string-formatting| string-formatting["party-robot"]
style string-formatting fill:#0f0

functions -->|type-conversion| type-conversion["lucky-numbers"]
style type-conversion fill:#0f0

strings -->|integer-types| integer-types["hyperinflation-hits-hyperia"]
style integer-types fill:#0f0

conditionals -->|bitwise-operations| bitwise-operations["secrets"]
style bitwise-operations fill:#0f0

conditionals -->|recursion| recursion["pipers-pie"]
style recursion fill:#0f0

functions -->|associative-arrays| associative-arrays["gross-store"]
style associative-arrays fill:#0f0

string-formatting -->|tuples| tuples["tisbury-treasure-hunt"]
arrays -->|tuples| tuples["tisbury-treasure-hunt"]
style tuples fill:#0f0

slices -->|multi-dimensional-arrays| multi-dimensional-arrays["exercism-matrix"]
functions -->|multi-dimensional-arrays| multi-dimensional-arrays["exercism-matrix"]
style multi-dimensional-arrays fill:#0f0

multi-dimensional-arrays -->|higher-order-functions| higher-order-functions["cheese-club"]
style higher-order-functions fill:#0f0

higher-order-functions -->|ranges| ranges["boutique-bookkeeping"]
structs -->|ranges| ranges["boutique-bookkeeping"]
ufcs -->|ranges| ranges["boutique-bookkeeping"]
string-formatting -->|ranges| ranges["boutique-bookkeeping"]
style ranges fill:#0f0

string-formatting -->|nullable| nullable["name-badges"]
structs -->|nullable| nullable["name-badges"]
style nullable fill:#0f0

functions -->|exceptions| exceptions["calculator-conundrum"]
string-formatting -->|exceptions| exceptions["calculator-conundrum"]
switch-statements -->|exceptions| exceptions["calculator-conundrum"]
style exceptions fill:#0f0

structs -->|classes| classes["ellens-alien-game"]
exceptions -->|classes| classes["ellens-alien-game"]
style classes fill:#0f0

classes -->|properties| properties["weighing-machine"]
style properties fill:#0f0

classes -->|inheritance| inheritance["wizards-and-warriors"]
style inheritance fill:#0f0

inheritance -->|interfaces| interfaces["remote-control-competition"]
slices -->|interfaces| interfaces["remote-control-competition"]
style interfaces fill:#0f0

overloading -->|templates| templates["treasure-chest"]
style templates fill:#0f0

classes -->|immutability| immutability["authentication-system"]
associative-arrays -->|immutability| immutability["authentication-system"]
style immutability fill:#0f0

structs -->|contracts| contracts["safety-harness"]
exceptions -->|contracts| contracts["safety-harness"]
style contracts fill:#0f0

ranges -->|regular-expressions| regular-expressions["regular-chatbot"]
style regular-expressions fill:#0f0

functions -->|randomness| randomness["captains-log"]
slices -->|randomness| randomness["captains-log"]
string-formatting -->|randomness| randomness["captains-log"]
style randomness fill:#0f0

exceptions -->|dates-times| dates-times["booking-up-for-beauty"]
style dates-times fill:#0f0
```
