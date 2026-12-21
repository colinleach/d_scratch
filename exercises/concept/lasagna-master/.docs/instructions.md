# Instructions

In this exercise you will write some more code to help you prepare a brilliant lasagna from your favorite cookbook.

A lasagna is made of layers, and here each layer is named by a `string`, a value that holds text, such as `"sauce"` or `"noodles"`.
The layers are an array of them, a `string[]`, and strings can be compared with `==`, like numbers.

## 1. Estimate the preparation time

Complete the `preparationTime` function, which takes two parameters:

- `layers`: the layers of the lasagna, an `in string[]`;
- `averageTime`: the average number of minutes to prepare one layer, an `int`.

It returns, as an `int`, the preparation time in minutes.

```d
preparationTime(["sauce", "noodles", "sauce", "meat"], 3) // => 12
```

## 2. Compute the amounts of noodles and sauce

Each `"noodles"` layer needs 50 grams of noodles, and each `"sauce"` layer needs 0.2 liters of sauce.

Complete the `quantities` function, which returns nothing, and takes three parameters:

- `layers`: the layers of the lasagna, an `in string[]`;
- `noodles`: an `out int`, for the grams of noodles needed;
- `sauce`: an `out double`, for the liters of sauce needed.

```d
int noodles;
double sauce;
quantities(["sauce", "noodles", "sauce", "noodles"], noodles, sauce);
noodles // => 100
sauce   // => 0.4
```

## 3. Add the secret ingredient

A friend once made you an amazing lasagna, and has sent you the list of ingredients.
The last item on that list is the "secret ingredient".

Complete the `addSecretIngredient` function, which returns nothing, and takes two parameters:

- `friendsList`: your friend's ingredients, an `in string[]`;
- `myList`: your own ingredients, a `string[]`, whose last item is always `"?"`.

Replace the `"?"` in your list with the last item of your friend's list, and change nothing else.
Both lists have at least one item.

```d
string[] myList = ["noodles", "meat", "?"];
addSecretIngredient(["sauce", "kampot pepper"], myList);
myList // => ["noodles", "meat", "kampot pepper"]
```

## 4. Add a layer

You decide that your lasagna needs one more layer on top.

Complete the `addLayer` function, which returns nothing, and takes two parameters:

- `layers`: the layers so far, a `ref string[]`;
- `layer`: the new layer, a `string`.

It adds the new layer at the end of the caller's array.

```d
string[] layers = ["sauce", "noodles"];
addLayer(layers, "mozzarella");
layers // => ["sauce", "noodles", "mozzarella"]
```

## 5. Scale the recipe

The amounts in your cookbook are enough for two portions.
You want the amounts for a different number of portions.

Complete the `scaleRecipe` function, which takes two parameters:

- `amounts`: the amounts for two portions, an `in double[]`;
- `portions`: the number of portions that you want, an `int`.

It returns, as a new `double[]`, the amounts for that number of portions.
The original amounts do not change.

```d
scaleRecipe([1.2, 3.6, 10.5], 4) // => [2.4, 7.2, 21]
```
