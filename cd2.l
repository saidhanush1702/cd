%{
#include <stdio.h>
#include <stdlib.h>

int line_no = 1;
%}

/* Regular Expression Definitions */
IDENTIFIER     [a-zA-Z_][a-zA-Z0-9_]*
NUMBER         [0-9]+(\.[0-9]+)?
OPERATOR       [+\-*/=<>!]+
COMMENT1       "//".*
COMMENT2       "/*"([^*]|\*+[^*/])*\*+"/"
KEYWORD        (int|float|if|else|while|for|return|char|double|void)
WHITESPACE     [ \t]+

%%

{KEYWORD}       { printf("Keyword\t\t: %s\n", yytext); }
{IDENTIFIER}    { printf("Identifier\t: %s\n", yytext); }
{NUMBER}        { printf("Constant\t: %s\n", yytext); }
{COMMENT1}      { printf("Comment\t\t: %s\n", yytext); }
{COMMENT2}      { printf("Comment\t\t: %s\n", yytext); }
{OPERATOR}      { printf("Operator\t: %s\n", yytext); }
"("             { printf("Punctuation\t: %s\n", yytext); }
")"             { printf("Punctuation\t: %s\n", yytext); }
"{"             { printf("Punctuation\t: %s\n", yytext); }
"}"             { printf("Punctuation\t: %s\n", yytext); }
";"             { printf("Punctuation\t: %s\n", yytext); }
","             { printf("Punctuation\t: %s\n", yytext); }

\n              { line_no++; }
{WHITESPACE}    { /* Ignore spaces and tabs */ }

.               { printf("Unknown\t\t: %s\n", yytext); }

%%

int main()
{
    printf("Enter the code (Press Ctrl+D to end input):\n\n");
    yylex();
    printf("\nTotal Lines: %d\n", line_no);
    return 0;
}

int yywrap()
{
    return 1;
}
