%{
%}

%%
"if"|"else"|"while"|"for"|"return"|"int"|"float"|"void"|"char"  { printf("KEYWORD: %s\n", yytext); }

[0-9]+                      { printf("INTEGER: %s\n", yytext); }
[0-9]+\.[0-9]+              { printf("FLOAT: %s\n", yytext); }

[a-zA-Z_][a-zA-Z0-9_]*      { printf("IDENTIFIER: %s\n", yytext); }

"+"|"-"|"*"|"/"|"="|"<"|">"|"<="|">="|"=="|"!="|"&&"|"||"  { printf("OPERATOR: %s\n", yytext); }

"//".* { printf("COMMENT: %s\n", yytext); }
"/*"([^*]|\*+[^*/])*\*+"/"  { printf("COMMENT: %s\n", yytext); }

[ \t\n]+    { /* ignore whitespace */ }
.           { printf("OTHER: %s\n", yytext); }

%%

int yywrap() { return 1; }

int main() {
    yylex();
    return 0;
}
