%{
#include <stdio.h>

int char_count = 0;
int word_count = 0;
int line_count = 0;
int space_count = 0;
%}

/* Rules */
%%
[ \t]       { space_count++; char_count += yyleng; }    /* Count spaces and tabs */
\n          { line_count++; char_count++; }             /* Count newlines */
[a-zA-Z0-9_]+ { word_count++; char_count += yyleng; }  /* Count words */
.           { char_count += yyleng; }                  /* Count any other character */
%%

int main(int argc, char **argv) {
    yylex();   /* Run the lexer */

    printf("Characters: %d\n", char_count);
    printf("Words: %d\n", word_count);
    printf("Blank spaces: %d\n", space_count);
    printf("Lines: %d\n", line_count);

    return 0;
}

int yywrap() {
    return 1;
}
