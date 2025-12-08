%{
#include <cstdio>
#include <cctype>
#include <cstdlib>

int yylex();
void yyerror(const char *s);
int result;  // store the final computed value
%}

/* Operator precedence */
%left '+' '-'
%left '*' '/'

%token NUM

%%

/* Top-level rule: assign final value to result */
input: expr { result = $1; }
     ;

expr: expr '+' expr { $$ = $1 + $3; }
    | expr '-' expr { $$ = $1 - $3; }
    | expr '*' expr { $$ = $1 * $3; }
    | expr '/' expr {
        if ($3 == 0)
            yyerror("Division by zero");
        else
            $$ = $1 / $3;
      }
    | NUM { $$ = $1; }
    ;

%%

int yylex() {
    int c;

    /* Skip whitespace */
    while ((c = getchar()) == ' ' || c == '\t' || c == '\n');

    if (c == EOF)
        return 0;

    /* Operators */
    if (c == '+' || c == '-' || c == '*' || c == '/')
        return c;

    /* Numbers */
    if (std::isdigit(c)) {
        int val = 0;
        do {
            val = val * 10 + (c - '0');
            c = getchar();
        } while (std::isdigit(c));
        ungetc(c, stdin);
        yylval = val;
        return NUM;
    }

    return 0;  // invalid character
}

void yyerror(const char *s) {
    printf("Error: %s\n", s);
}

int main() {
    printf("Enter an expression:\n");
    if (yyparse() == 0) {
        printf("Result: %d\n", result);
    } else {
        printf("Invalid Expression\n");
    }
    return 0;
}
