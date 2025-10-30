// Write a ‘C’ program to implement lexical analyzer using c program. 

#include <stdio.h>
#include <ctype.h>
#include <string.h>

#define MAX_LEN 100

// List of keywords
char keywords[][10] = {
    "int", "float", "if", "else", "while", "for", "return", "char", "double", "void"
};

// Function to check if a word is a keyword
int isKeyword(char *word) {
    for (int i = 0; i < 10; i++) {
        if (strcmp(word, keywords[i]) == 0)
            return 1;
    }
    return 0;
}

// Main function
int main() {
    FILE *fp;
    char ch, buffer[MAX_LEN];
    int i = 0;

    fp = fopen("input.c", "r"); // Input file (create a file named input.c in same directory)
    if (!fp) {
        printf("Error! Cannot open file.\n");
        return 0;
    }

    printf("Lexical Analysis Output:\n\n");

    while ((ch = fgetc(fp)) != EOF) {
        // Identifiers or Keywords
        if (isalpha(ch) || ch == '_') {
            buffer[i++] = ch;
            while (isalnum(ch = fgetc(fp)) || ch == '_') {
                buffer[i++] = ch;
            }
            buffer[i] = '\0';
            i = 0;

            if (isKeyword(buffer))
                printf("Keyword\t\t: %s\n", buffer);
            else
                printf("Identifier\t: %s\n", buffer);

            ungetc(ch, fp);
        }

        // Numbers / Constants
        else if (isdigit(ch)) {
            buffer[i++] = ch;
            while (isdigit(ch = fgetc(fp)) || ch == '.') {
                buffer[i++] = ch;
            }
            buffer[i] = '\0';
            i = 0;

            printf("Constant\t: %s\n", buffer);
            ungetc(ch, fp);
        }

        // Operators
        else if (ch == '+' || ch == '-' || ch == '*' || ch == '/' ||
                 ch == '=' || ch == '<' || ch == '>' || ch == '!') {
            buffer[0] = ch;
            buffer[1] = '\0';
            printf("Operator\t: %s\n", buffer);
        }

        // Special symbols
        else if (ch == ';' || ch == ',' || ch == '(' || ch == ')' ||
                 ch == '{' || ch == '}' || ch == '[' || ch == ']') {
            printf("Special Symbol\t: %c\n", ch);
        }

        // Comments
        else if (ch == '/') {
            char next = fgetc(fp);
            if (next == '/') {
                while ((ch = fgetc(fp)) != '\n' && ch != EOF);
                printf("Comment\t\t: //...\n");
            } else if (next == '*') {
                while ((ch = fgetc(fp)) != EOF) {
                    if (ch == '*' && (next = fgetc(fp)) == '/') {
                        break;
                    }
                }
                printf("Comment\t\t: /*...*/\n");
            } else {
                ungetc(next, fp);
            }
        }

        // Ignore whitespace and newlines
        else if (isspace(ch)) {
            continue;
        }
    }

    fclose(fp);
    return 0;
}
