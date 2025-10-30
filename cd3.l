%{
#include <stdio.h>

int capital_count = 0;   // Counter for capital letters
%}

/* Regular expression for capital letters */
CAPITAL     [A-Z]

%%

{CAPITAL}   { 
                printf("Capital Letter: %s\n", yytext);
                capital_count++; 
            }

.           { /* Ignore all other characters */ }

\n          { /* Ignore new lines */ }

%%

int main()
{
    printf("Enter text (Press Ctrl+D to end input):\n\n");
    yylex();
    printf("\nTotal Capital Letters: %d\n", capital_count);
    return 0;
}

int yywrap()
{
    return 1;
}
