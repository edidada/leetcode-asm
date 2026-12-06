#include "test_util.h"

char *removeOuterParentheses(char *s);

int main(void)
{
    char b1[] = "(()())(())";
    CHECK_STR_EQ(removeOuterParentheses(b1), "()()()");

    char b2[] = "(()())(())(()(()))";
    CHECK_STR_EQ(removeOuterParentheses(b2), "()()()()(())");

    char b3[] = "()()";
    CHECK_STR_EQ(removeOuterParentheses(b3), "");

    puts("1021. Remove Outermost Parentheses: OK");
    return 0;
}
