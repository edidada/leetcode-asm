#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxDepthString(char *s);

int main(void)
{
    char s1[] = "(1+(2*3)+((8)/4))+1";
    CHECK_EQ_INT(maxDepthString(s1), 3);

    char s2[] = "(1)+((2))+(((3)))";
    CHECK_EQ_INT(maxDepthString(s2), 3);

    char s3[] = "()";
    CHECK_EQ_INT(maxDepthString(s3), 1);

    char s4[] = "(())";
    CHECK_EQ_INT(maxDepthString(s4), 2);

    char s5[] = "((()))";
    CHECK_EQ_INT(maxDepthString(s5), 3);

    char s6[] = "1+(2*3)/(2-1)";
    CHECK_EQ_INT(maxDepthString(s6), 1);

    char s7[] = "1";
    CHECK_EQ_INT(maxDepthString(s7), 0);

    char s8[] = "";
    CHECK_EQ_INT(maxDepthString(s8), 0);

    char s9[] = "()(()())";
    CHECK_EQ_INT(maxDepthString(s9), 2);

    puts("1614. Maximum Nesting Depth of the Parentheses: OK");
    return 0;
}
