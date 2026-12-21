# Instructions

Azara and Rui are a team in a pirate treasure hunt.
Azara has a list of treasures with map coordinates, and Rui has a list of places with map coordinates.
The two write their coordinates differently, so they have asked you to help them match the lists.

The file declares these tuple types:

| Type         | Fields                                              |
| ------------ | --------------------------------------------------- |
| `Treasure`   | `name`, `coordinate`, such as `"4B"`                |
| `Coordinate` | `number`, `letter`, each a `char`, a single character, such as `'4'` |
| `Location`   | `name`, `coordinate` (a `Coordinate`), `quadrant`   |
| `Record`     | `coordinate`, `location`, `quadrant`, `treasure`    |

All the fields are strings, except the two in `Coordinate`, and the `coordinate` of a `Location`.

## 1. Extract a coordinate

Complete the `getCoordinate` function, which takes a `Treasure`, `treasure`, and returns its coordinate, a `string`.

```d
getCoordinate(Treasure("Brass Spyglass", "4B")) // => "4B"
```

## 2. Convert a coordinate

Complete the `convertCoordinate` function, which takes a `string`, `coordinate`, of two characters, a digit and a letter, and returns a `Coordinate`.

```d
convertCoordinate("2A") // => Coordinate('2', 'A')
```

## 3. Match coordinates

Complete the `compareRecords` function, which takes a `Treasure`, `treasure`, and a `Location`, `location`, and returns a `bool`, `true` if they are at the same coordinate.

```d
compareRecords(Treasure("Brass Spyglass", "4B"),
    Location("Seaside Cottages", Coordinate('1', 'C'), "Blue")) // => false
```

## 4. Combine matched records

Complete the `createRecord` function, which takes a `Treasure`, `treasure`, and a `Location`, `location`, and returns a `Record`.

If the two are at the same coordinate, the record holds the treasure's coordinate, the location's name and quadrant, and the treasure's name.
Otherwise, every field of the record is empty.

```d
createRecord(Treasure("Brass Spyglass", "4B"),
    Location("Abandoned Lighthouse", Coordinate('4', 'B'), "Blue"))
// => Record("4B", "Abandoned Lighthouse", "Blue", "Brass Spyglass")
```

## 5. Describe a record

Complete the `describeRecord` function, which takes a `Record`, `record`, and returns a `string` of the form `"<coordinate>: <location> (<quadrant>) hides the <treasure>"`.

```d
describeRecord(Record("4B", "Abandoned Lighthouse", "Blue", "Brass Spyglass"))
// => "4B: Abandoned Lighthouse (Blue) hides the Brass Spyglass"
```
