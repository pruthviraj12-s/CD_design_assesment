%{
#include "parser.tab.h"
#include <stdio.h>
%}

%%
[a-zA-Z][a-zA-Z0-9]*   { return ID; }
[0-9]+                 { return NUM; }

"+"                    { return PLUS; }
"-"                    { return MINUS; }
"*"                    { return MUL; }
"/"                    { return DIV; }

"="                    { return ASSIGN; }
";"                    { return SEMI; }

[ \t\n]                ;

. {
    printf("Invalid Character: %s\n", yytext);
}
%%

int yywrap()
{
    return 1;
}