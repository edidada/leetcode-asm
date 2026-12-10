#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countHomogenous(char *s);

int main(void)
{
    char a1[] = "abbcccaa";
    CHECK_EQ_INT(countHomogenous(a1), 13);

    char a2[] = "xy";
    CHECK_EQ_INT(countHomogenous(a2), 2);

    char a3[] = "zzzzz";
    CHECK_EQ_INT(countHomogenous(a3), 15);

    char a4[] = "a";
    CHECK_EQ_INT(countHomogenous(a4), 1);

    char a5[] = "ab";
    CHECK_EQ_INT(countHomogenous(a5), 2);

    char a6[] = "aaaa";
    CHECK_EQ_INT(countHomogenous(a6), 10);

    puts("1759. Count Number of Homogenous Substrings: OK");
    return 0;
}
