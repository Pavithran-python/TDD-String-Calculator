# TDD – String Calculator (Dart)

A pure-Dart implementation of the **String Calculator** kata using **Test-Driven Development.

**Repo:** [https://github.com/Pavithran-python/TDD-String-Calculator](https://github.com/Pavithran-python/TDD-String-Calculator)
**Language:** Dart (SDK ≥ 3.0)
**Package name used in code:** `calculator`

---

## ✅ What this project does (Functionality)

* **Adds numbers from a string**

    * Default delimiters: comma `,` and newline `\n`
      Examples: `"1,2" → 3`, `"1\n2,3" → 6`
* **Custom delimiters via header**

    * Single: `//;\n1;2` → `3`
    * Any length: `//[***]\n1***2***3` → `6`
    * Multiple (incl. any length): `//[*][%]\n1*2%3` → `6`, `//[***][%%]\n1***2%%3` → `6`
    * **Overlapping delimiters handled** by matching longer ones first (e.g., `//[**][***]`)
* **Negatives are forbidden**

    * Throws `FormatException` and **lists all negatives** in the message
      Example: `"-1,2,-3"` → `FormatException("Negatives not allowed: -1, -3")`
* **Ignore numbers > 1000**

    * `2,1001` → `2` (1001 ignored); `1000` still counts
* **Whitespace trimmed**

    * `" 3 , 4 "` → `7`
* **Header validation**

    * Invalid custom delimiter headers throw `FormatException` with a clear message

A commented block of **failure-case (RED) tests** is included in `test/string_calculator_test.dart` to demonstrate TDD while keeping the final submission green.

---

## 📦 How to download

```bash
git clone https://github.com/Pavithran-python/TDD-String-Calculator.git
cd TDD-String-Calculator
```

## ▶️ How to run

### 1) Check Dart & install dependencies

```bash
dart --version
dart pub get
```

### 2) Run all tests (primary way to run the project)

```bash
dart test
```

**Useful variants**

```bash
dart test -r expanded                   # verbose
dart test --name "Negatives"            # run a group by name
dart test --name "single negative"      # run a single test by name
```

---

## 🧪 Tests included

`test/string_calculator_test.dart` covers:

* **Basics:** empty, single, two, many, trimming, boundary cases
* **Newlines:** mixes of commas/newlines (e.g., `"1\n2,3" → 6`)
* **Custom delimiters:** single, long `[***]`, multiple `[*][%]`, multiple-long `[***][%%]`, regex-meta (`.` or `^`), overlapping `[**][***]`
* **Negatives:** throws with **all negatives** listed
* **Ignore > 1000:** `1001+` ignored; `1000` counts

At the top, there’s a commented **“Failure-case (RED) examples”** group you can temporarily uncomment to intentionally make a test fail (to show your TDD process), then fix and re-comment to keep the suite green.

## 🧠 How the code works (short)

`lib/string_calculator.dart` exposes `class StringCalculator` with `int add(String input)`:

1. Parses an optional header (`//...\n`) to collect custom delimiters

    * Supports single, any-length `[***]`, and multiple `[...][...]`
2. Builds a delimiter **regex sorted by length (DESC)** so long delimiters match before shorter/overlapping ones
3. Splits the numbers string by the regex, trims tokens, converts to `int`
4. **Ignores numbers > 1000**; **throws** if any negatives (listing them all)
5. Returns the sum