%{
#include <stdio.h>
#include <ctype.h>

int yylex();
void yyerror(const char *s);  // Use const to avoid C++ warnings
%}

/* Tokens */
%token NUM VAR

/* Operator precedence (resolves shift/reduce conflicts) */
%left '+' '-'
%left '*' '/'

%%

/* Grammar for arithmetic expressions */
expr: expr '+' expr
    | expr '-' expr
    | expr '*' expr
    | expr '/' expr
    | NUM
    | VAR
    ;

%%

/* Lexical analyzer embedded in YACC */
int yylex() {
    int c;

    /* Skip whitespace */
    while ((c = getchar()) == ' ' || c == '\t' || c == '\n');

    if (c == EOF)
        return 0;

    /* Operators */
    if (c == '+' || c == '-' || c == '*' || c == '/')
        return c;

    /* Variable: lowercase letter followed by digit */
    if (islower(c)) {
        int next = getchar();
        if (isdigit(next)) {
            return VAR;
        } else {
            ungetc(next, stdin);
            return 0;  /* invalid variable */
        }
    }

    /* Number */
    if (isdigit(c)) {
        while (isdigit(c = getchar()));  /* consume all digits */
        ungetc(c, stdin);
        return NUM;
    }

    return 0;  /* invalid character */
}

/* Error handler */
void yyerror(const char *s) {
    printf("Error: %s\n", s);
}

int main() {
    printf("Enter an expression:\n");
    if (yyparse() == 0)
        printf("Valid Expression\n");
    else
        printf("Invalid Expression\n");
    return 0;
}
