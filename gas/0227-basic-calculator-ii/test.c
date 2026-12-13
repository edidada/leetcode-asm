#include "leetcode.h"
#include "test_util.h"

int calculateII(char *s);

int main(void)
{
    char a[] = "3+2*2";
    CHECK_EQ_INT(calculateII(a), 7);

    char b[] = " 3/2 ";
    CHECK_EQ_INT(calculateII(b), 1);

    char c[] = " 3+5 / 2 ";
    CHECK_EQ_INT(calculateII(c), 5);

    char d[] = "0-2147483647";
    CHECK_EQ_INT(calculateII(d), -2147483647);

    char e[] = "42";
    CHECK_EQ_INT(calculateII(e), 42);

    char f[] = "1*2-3/4+5*6-7*8+9/10";
    CHECK_EQ_INT(calculateII(f), -24);

    char g[] = "100000000/2*3";
    CHECK_EQ_INT(calculateII(g), 150000000);

    puts("227. Basic Calculator II: OK");
    return 0;
}