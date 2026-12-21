# Instructions

The authentication system of a company has a security problem: any part of the program that reads it can also change it.
Your job is to stop that.

The file declares the struct `Identity`, with an `email` and an `eyeColor`, and the class `Authenticator`, which holds an admin and the developers.
The method headers are there, but they allow too much: you change the headers as well as writing the bodies.

The tests check what the compiler allows, and stop with a message that says what is still wrong.

## 1. Allow reading a const system

Complete `adminEmail`, which returns the admin's email, a `string`, and `developerCount`, which returns the number of developers, a `size_t`.
Change their headers so that they can be called on a `const Authenticator`.

## 2. Protect the admin

Complete `admin`, which returns the admin.
It now gives a `ref` to the admin itself, which lets the caller change it.
Change the header so that it can be called on a `const Authenticator`, and so that the caller can read the admin but cannot change or replace it.

## 3. Protect the developers

Complete `developers`, which returns the associative array of the developers, by name.
Change the header so that it can be called on a `const Authenticator`, and so that the caller cannot add, remove or change a developer.

## 4. List the developers' names

Complete `developerNames`, which returns the names of the developers in alphabetical order.
Change the header so that it can be called on a `const Authenticator`, and returns an `immutable(string)[]`: the names cannot be overwritten, but the caller may append to its own list.

```d
auth.developerNames() // => ["Anders", "Bertrand"]
```
