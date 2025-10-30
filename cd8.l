%{
#include <stdio.h>

int word_count = 0;
int line_count = 0;
%}

/* Regular Expressions */
WORD    [a-zA-Z0-9_]+
NEWLINE \n
SPACE   [ \t]+

%%

{WORD}      { word_count++; }       /* Count each word */
{NEWLINE}   { line_count++; }       /* Count each new line */
{SPACE}     { /* Ignore spaces and tabs */ }
.           { /* Ignore other characters */ }

%%

int main()
{
    printf("Enter text (Press Ctrl+D to end input):\n\n");
    yylex();
    printf("\nTotal Lines: %d\n", line_count);
    printf("Total Words: %d\n", word_count);
    return 0;
}

int yywrap()
{
    return 1;
}
