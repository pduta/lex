%{
#include <cstdio>
#include <cstdlib>

int yylex();
void yyerror(const char *s);
%}

/* Tokens */
%token A B

%%

/* Top-level rule: the entire input must be one valid string */
input: sequence '\n' { printf("Valid string\n"); }
     ;

sequence: A B_LIST
        ;

B_LIST: B { /* at least one B */ }
      | B B_LIST
      ;

%%

int yylex() {
    int c = getchar();

    if (c == EOF) return 0;   // end-of-file
    if (c == '\n') return '\n'; // end-of-line

    if (c == 'a') return A;
    if (c == 'b') return B;

    return -1;  // invalid character
}

void yyerror(const char *s) {
    printf("Invalid string\n");
    exit(1); // Stop parsing immediately on error
}

int main() {
    printf("Enter a string:\n");
    yyparse();
    return 0;
}
