#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numberOfSubstrings(char *s, int k);

int main(void)
{
    CHECK_EQ_INT(numberOfSubstrings("abacb", 2), 4);
    CHECK_EQ_INT(numberOfSubstrings("aaaa", 2), 6);
    CHECK_EQ_INT(numberOfSubstrings("abc", 2), 0);
    CHECK_EQ_INT(numberOfSubstrings("aaabbb", 3), 7);
    CHECK_EQ_INT(numberOfSubstrings("a", 1), 1);
    CHECK_EQ_INT(numberOfSubstrings("abcd", 1), 10);

    puts("3325. Count Substrings With K-Frequency Characters I: OK");
    return 0;
}
