%{
#include <stdio.h>
%}
%%
^abcd$    {
            printf("%s\n", yytext);       /* prints "abcd" */
            printf("%.3s\n", yytext);     /* prints first 3 chars: "abc" */
            printf("%.2s\n", yytext);     /* prints first 3 chars: "ab" */
            printf("%.1s\n", yytext);     /* prints first 1 char: "a" */
         }
.|\n      { /* ignore everything else */ }

%%

int main(void) {
    yylex();
    return 0;
}
int yywrap( ) 
{ 
return 1;
}
