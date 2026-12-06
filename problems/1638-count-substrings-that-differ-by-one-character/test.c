#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countSubstrings(char *s, char *t);

int main(void)
{
    CHECK_EQ_INT(countSubstrings("aba", "baba"), 6);
    CHECK_EQ_INT(countSubstrings("ab", "bb"), 3);
    CHECK_EQ_INT(countSubstrings("a", "a"), 0);
    CHECK_EQ_INT(countSubstrings("a", "b"), 1);
    CHECK_EQ_INT(countSubstrings("abc", "abc"), 6);
    CHECK_EQ_INT(countSubstrings("abcd", "wxyz"), 12);

    puts("1638. Count Substrings That Differ by One Character: OK");
    return 0;
}
