#include <stdbool.h>
#include "test_util.h"

int maxDistinct(char *s);

int main(void)
{
    char a[] = "abab";
    CHECK_EQ_INT(maxDistinct(a), 2);
    char b[] = "abcd";
    CHECK_EQ_INT(maxDistinct(b), 4);
    char c[] = "aaaa";
    CHECK_EQ_INT(maxDistinct(c), 1);
    char d[] = "a";
    CHECK_EQ_INT(maxDistinct(d), 1);
    char e[] = "abcdefghijklmnopqrstuvwxyz";
    CHECK_EQ_INT(maxDistinct(e), 26);

    puts("3760. Maximum Substrings With Distinct Start: OK");
    return 0;
}