# Instructions

A company is building a chatbot, and has hired you to help it to understand and to write messages.
Solve each task with a regular expression.

## 1. Recognize a command

A message is a command when it begins with the word "Chatbot", in any mixture of capitals and small letters.

Complete the `isValidCommand` function, which takes a `string`, `message`, and returns a `bool`.

```d
isValidCommand("CHATBOT, play a song")  // => true
isValidCommand("Hey Chatbot, hello")    // => false
```

## 2. Remove the emoji codes

In the messages, each emoji appears as the word `emoji` followed by its number, such as `emoji3465`.

Complete the `removeEmoji` function, which takes a `string`, `message`, and returns a `string` without the emoji codes.
Leave the spaces as they are.

```d
removeEmoji("I love games emoji3465 so much") // => "I love games  so much"
```

## 3. Check a phone number

A phone number has the form `(+##) ###-###-###`, where each `#` is a digit, with nothing before or after it.

Complete the `checkPhoneNumber` function, which takes a `string`, `number`, and returns a `string`:

- for a good number, `"Thanks! You can now download me to your phone."`;
- otherwise, `"Oops, it seems like I can't reach out to <number>"`.

```d
checkPhoneNumber("659-771-594")
// => "Oops, it seems like I can't reach out to 659-771-594"
```

## 4. Find the web addresses

For this chatbot, a web address is two or more words joined by dots, such as `exercism.org`, where a word is made of letters, digits and underscores.

Complete the `getURLs` function, which takes a `string`, `message`, and returns a `string[]` of the addresses, in order.

```d
getURLs("I learned a lot from exercism.org.") // => ["exercism.org"]
```

## 5. Greet the user

Names are stored as `"surname, first name"`, each a single word.

Complete the `niceToMeetYou` function, which takes such a `string`, `fullName`, and returns a greeting with the names the right way round.

```d
niceToMeetYou("Smith, John") // => "Nice to meet you, John Smith"
```
