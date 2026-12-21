# Instructions

A friend of yours has an old wholesale shop called *Gross Store*.
The name comes from the way that it sells things: by the dozen, and by the [gross][wiki-gross], which is twelve dozen.
You are to build the point of sale system, which keeps each customer's bill.

A bill is an `int[string]`: each key is the name of an item, and its value is the quantity.

## 1. Store the units of measurement

Complete the `units` function, which returns an `int[string]` that maps the name of each unit to its quantity:

| Unit                   | Quantity |
| ---------------------- | -------- |
| `"quarter_of_a_dozen"` | 3        |
| `"half_of_a_dozen"`    | 6        |
| `"dozen"`              | 12       |
| `"small_gross"`        | 120      |
| `"gross"`              | 144      |
| `"great_gross"`        | 1728     |

```d
units()["dozen"] // => 12
```

## 2. Create a new bill

Complete the `newBill` function, which returns an empty bill.

```d
newBill().length // => 0
```

## 3. Add an item to the bill

Complete the `addItem` function, which takes `ref int[string] bill`, `const int[string] units`, `string item` and `string unit`, and returns a `bool`.

- If the unit is not in `units`, it returns `false`, and leaves the bill as it is.
- Otherwise it adds the quantity of the unit to the item on the bill, and returns `true`.

```d
int[string] bill;
addItem(bill, units(), "carrot", "dozen") // => true
bill["carrot"]                            // => 12
```

## 4. Remove an item from the bill

Complete the `removeItem` function, which takes the same parameters as `addItem`, and returns a `bool`.

It returns `false`, and leaves the bill as it is, if the item is not on the bill, if the unit is not in `units`, or if the bill has less of the item than the unit's quantity.

Otherwise it takes the quantity of the unit away from the item, and returns `true`.
An item with nothing left is removed from the bill.

```d
int[string] bill = ["carrot": 12];
removeItem(bill, units(), "carrot", "dozen") // => true
bill.length                                  // => 0
```

## 5. Look up the quantity of an item

Complete the `itemQuantity` function, which takes a bill, `const int[string] bill`, and a `string`, `item`.
It returns, as an `int`, the quantity of the item on the bill, or 0 if it is not there.

```d
itemQuantity(["carrot": 12], "carrot") // => 12
itemQuantity(["carrot": 12], "pear")   // => 0
```

## 6. Count everything on the bill

Complete the `totalQuantity` function, which takes a bill, and returns an `int`, the quantities of all its items added together.

```d
totalQuantity(["carrot": 12, "grape": 3]) // => 15
```

## 7. List the items in order

Complete the `itemNames` function, which takes a bill, and returns a `string[]`, the names of its items in alphabetical order.

```d
itemNames(["pear": 1, "apple": 4]) // => ["apple", "pear"]
```

[wiki-gross]: https://en.wikipedia.org/wiki/Gross_(unit)
