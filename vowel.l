%{
#include <stdio.h>

int vowels = 0;
int consonants = 0;
%}

%%

[AEIOUaeiou]     { vowels++; }
[a-zA-Z]         { consonants++; }
.                { /* ignore anything else */ }

%%

int yywrap() {
    return 1;
}

int main() {
    yylex();
    printf("Vowels: %d\n", vowels);
    printf("Consonants: %d\n", consonants);
    return 0;
}
