#include <stdbool.h>
#include "test_util.h"

int minAddToMakeValid(char *s);

int main(void)
{
    char a[] = "())";
    CHECK_EQ_INT(minAddToMakeValid(a), 1);
    char b[] = "(((";
    CHECK_EQ_INT(minAddToMakeValid(b), 3);
    char c[] = "()";
    CHECK_EQ_INT(minAddToMakeValid(c), 0);
    char d[] = "()))((";
    CHECK_EQ_INT(minAddToMakeValid(d), 4);

    puts("921. Minimum Add to Make Parentheses Valid: OK");
    return 0;
}