#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

long long calculateScore(char *s);

int main(void)
{
    char a1[] = "aczzx";
    CHECK_EQ_INT(calculateScore(a1), 5);

    char a2[] = "abcdef";
    CHECK_EQ_INT(calculateScore(a2), 0);

    char a3[] = "zaz";
    CHECK_EQ_INT(calculateScore(a3), 1);

    char a4[] = "abba";
    CHECK_EQ_INT(calculateScore(a4), 0);

    char a5[] = "az";
    CHECK_EQ_INT(calculateScore(a5), 1);

    char a6[] = "azaz";
    CHECK_EQ_INT(calculateScore(a6), 2);

    char a7[] = "abcxyz";
    CHECK_EQ_INT(calculateScore(a7), 9);

    char a8[] = "zz";
    CHECK_EQ_INT(calculateScore(a8), 0);

    puts("3412. Find Mirror Score of a String: OK");
    return 0;
}
