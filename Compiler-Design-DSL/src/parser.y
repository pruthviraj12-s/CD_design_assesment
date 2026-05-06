%{
#include <stdio.h>
#include <stdlib.h>

void yyerror(const char *s);
int yylex();
%}

%token ID NUM
%token PLUS MINUS MUL DIV
%token ASSIGN SEMI

%%

statement:
      ID ASSIGN expression SEMI
      {
          printf("Valid Statement\n");
          printf("Parsing Successful\n");
      }
      ;

expression:
      expression PLUS term
    | expression MINUS term
    | term
    ;

term:
      term MUL factor
    | term DIV factor
    | factor
    ;

factor:
      ID
    | NUM
    ;

%%

void yyerror(const char *s)
{
    printf("Syntax Error\n");
}

int main()
{
    printf("Enter Expression:\n");
    yyparse();
    return 0;
}