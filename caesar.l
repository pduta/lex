%{
#include <stdio.h>
%}

%%

[A-Z]      {
                char c = yytext[0];
                c = ((c - 'A' + 3) % 26) + 'A';
                printf("%c", c);
           }

[a-z]      {
                char c = yytext[0];
                c = ((c - 'a' + 3) % 26) + 'a';
                printf("%c", c);
           }

.          { printf("%s", yytext); }

%%

int yywrap() {
    return 1;
}

int main() {
    yylex();
    return 0;
}
