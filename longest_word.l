%{
#include <stdio.h>
#include <string.h>

char longest[1024] = "";
%}

%%

[A-Za-z]+ {
                if (strlen(yytext) > strlen(longest)) {
                    strcpy(longest, yytext);
                }
          }

.         { /* ignore everything else */ }

%%

int yywrap() {
    return 1;
}

int main() {
    yylex();
    printf("Longest word: %s\n", longest);
    return 0;
}
