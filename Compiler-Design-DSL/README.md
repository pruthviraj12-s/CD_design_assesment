# Simple DSL Compiler

## Modules
- Lexical Analysis
- Parsing
- AST Construction
- Semantic Analysis
- Intermediate Code Generation

## Tools Used
- Flex
- Bison
- GCC

## Steps to Run

bison -d parser.y
flex lexer.l
gcc lex.yy.c parser.tab.c -o compiler
./compiler

## Sample Input
a=b+c*d;

## Sample Output
Valid Statement
Parsing Successful