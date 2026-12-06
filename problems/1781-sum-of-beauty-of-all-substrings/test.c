#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int beautySum(char *s);

int main(void)
{
    char a1[] = "aabcb";
    CHECK_EQ_INT(beautySum(a1), 5);

    char a2[] = "aabcbaa";
    CHECK_EQ_INT(beautySum(a2), 17);

    char a3[] = "x";
    CHECK_EQ_INT(beautySum(a3), 0);

    char a4[] = "abc";
    CHECK_EQ_INT(beautySum(a4), 0);

    char a5[] = "aaaa";
    CHECK_EQ_INT(beautySum(a5), 0);

    char a6[] = "aba";
    CHECK_EQ_INT(beautySum(a6), 1);

    puts("1781. Sum of Beauty of All Substrings: OK");
    return 0;
}
