# zigCalculate

A Simple Calculator written in Zig.

## Overview

![Demo](Assets/demo1.gif)

This is a really simple project that I decided to do. Even though it is simple, it is not as easy to implement it especially when working with low level language such as Zig. Good thing I have years of experience using it.

### Current Limitation

Anything checked is marked complete

- [X] Calculator cant print out exact float.
- [ ] I havent tried if it is really working on all platforms
- [X] Error handling
- [X] Math eq parsing.

## Features

- Addition
- Subtraction
- Multiplication
- Division
- Mathematical Equation

One nice addition would be to make a tokenizer to parse mathematical equation. It is actually simple and I have used a tokenizer before using Java. I think I can implement it.

### Math eq Parsing planning

Everything here is inside src/parser.zig

If im not mistaken, it is actually tokenizer -> tokens -> parser.

Tokenizer should have next() that go to the next token starting from pos 0.

Token should have a property of the operators including brackets.

- [X] Tokenizer that checks slice of chars([]u8)
- [X] honestly ill just brute force it

## Quick Start

Download the binary in release page according to your OS.

For Linux, make sure to run:

```bash
chmod +x /path/to/binary/zigCalculate
```

After that, just run it as normal `./zigCalculate`

For windows, just run the .exe file.

## AI Declaration

I have not asked any AI to do my code nor do I copy any AI in my code except for build.zig where I asked gemini to write it so that it can compile for all OSes. It is entirely handwritten. Though, I often get stuck debugging unknown error. I just ask gemini and explain it to me without giving the code because essentially the problem is solvable if I understand what went wrong.
