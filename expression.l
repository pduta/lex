%{
#include <stdio.h>
#include <string.h>

int i = 0, o = 0, k, flag = 0;
char id[10][10], op[10][10];
%}

%%

[0-9]+    { flag++; strcpy(id[i], yytext); i++; }
[+*]      { flag--; strcpy(op[o], yytext); o++; }
[ \t\n]+  { /* ignore whitespace */ }
.         { /* ignore any other character */ }

%%

int main(void) {
    printf("Enter the expression:\n");
    yylex();

    if (flag != 1) {
        printf("\nInvalid Expression\n");
    } else {
        printf("\nValid Expression\n");

        printf("\nOperators are:\n");
        for (k = 0; k < o; k++) {
            printf("%s\t", op[k]);
        }

        printf("\nIdentifiers are:\n");
        for (k = 0; k < i; k++) {
            printf("%s\t", id[k]);
        }
    }

    return 0;
}

int yywrap() {
    return 1;
}
