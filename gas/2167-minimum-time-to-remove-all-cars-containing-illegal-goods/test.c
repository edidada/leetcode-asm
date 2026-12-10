#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimumTime(char *s);

int main(void)
{
    char a1[] = "1100101";
    CHECK_EQ_INT(minimumTime(a1), 5);

    char a2[] = "0010";
    CHECK_EQ_INT(minimumTime(a2), 2);

    char a3[] = "0";
    CHECK_EQ_INT(minimumTime(a3), 0);

    char a4[] = "1";
    CHECK_EQ_INT(minimumTime(a4), 1);

    char a5[] = "101";
    CHECK_EQ_INT(minimumTime(a5), 2);

    char a6[] = "110";
    CHECK_EQ_INT(minimumTime(a6), 2);

    char a7[] = "011";
    CHECK_EQ_INT(minimumTime(a7), 2);

    char a8[] = "1001";
    CHECK_EQ_INT(minimumTime(a8), 2);

    puts("2167. Minimum Time to Remove All Cars Containing Illegal Goods: OK");
    return 0;
}
