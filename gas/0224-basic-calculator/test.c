#include "leetcode.h"
#include "test_util.h"

int calculate(char *s);

int main(void)
{
    char a[] = "1 + 1";
    CHECK_EQ_INT(calculate(a), 2);

    char b[] = " 2-1 + 2 ";
    CHECK_EQ_INT(calculate(b), 3);

    char c[] = "(1+(4+5+2)-3)+(6+8)";
    CHECK_EQ_INT(calculate(c), 23);

    char d[] = "2147483647";
    CHECK_EQ_INT(calculate(d), 2147483647);

    char e[] = "-2+ 1";
    CHECK_EQ_INT(calculate(e), -1);

    char f[] = "-(3+2)";
    CHECK_EQ_INT(calculate(f), -5);

    char g[] = "1-1+1";
    CHECK_EQ_INT(calculate(g), 1);

    puts("224. Basic Calculator: OK");
    return 0;
}
