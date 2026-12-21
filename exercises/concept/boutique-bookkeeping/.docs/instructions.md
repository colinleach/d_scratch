# Instructions

You are running an online fashion boutique, and keeping its books.

Each item of the inventory is an `Item`, with a `name`, a `string`, and a `price`, an `int` in dollars.
A price of 0 means that no price has been set.
The inventory is an array of items, and no function changes the one that it is given.

Each task can be solved with a short pipeline of functions on ranges.

## 1. Sort the inventory by price

Complete the `sortByPrice` function, which takes a `const Item[]`, `inventory`, and returns an `Item[]` with the items in order of price, the cheapest first.

```d
sortByPrice([Item("Dress", 65), Item("Socks", 20)])
// => [Item("Socks", 20), Item("Dress", 65)]
```

## 2. Find the items with no price

Complete the `withMissingPrice` function, which takes the inventory, and returns an `Item[]` of the items whose price is 0, in their original order.

```d
withMissingPrice([Item("Shirt", 40), Item("Pants", 0)]) // => [Item("Pants", 0)]
```

## 3. Count the expensive items

Complete the `expensiveItems` function, which takes the inventory and an `int`, `threshold`.
It returns, as a `size_t`, the type of a length, how many items cost more than the threshold.

```d
expensiveItems([Item("Skirt", 50), Item("Coat", 120)], 50) // => 1
```

## 4. Find the cheapest item

Complete the `cheapestItem` function, which takes the inventory, and returns the `Item` with the lowest price.
The inventory given to it has at least one item, and every item has a price.

```d
cheapestItem([Item("Skirt", 50), Item("Hat", 25)]) // => Item("Hat", 25)
```

## 5. Add up the prices

Complete the `totalPrice` function, which takes the inventory, and returns, as an `int`, the total of the prices.

```d
totalPrice([Item("Skirt", 50), Item("Hat", 25)]) // => 75
```

## 6. Make the price tags

Complete the `priceTags` function, which takes the inventory, and returns a `string[]` with a tag of the form `"name: $price"` for each item that has a price, in their original order.

```d
priceTags([Item("Skirt", 50), Item("Tie", 0)]) // => ["Skirt: $50"]
```
