#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char *a1[] = {"flower", "flow", "flight"};
    CHECK_STR_EQ(longestCommonPrefix(a1, 3), "fl");

    char *a2[] = {"dog", "racecar", "car"};
    CHECK_STR_EQ(longestCommonPrefix(a2, 3), "");

    char *a3[] = {"alone"};
    CHECK_STR_EQ(longestCommonPrefix(a3, 1), "alone");

    char *a4[] = {"abc", "abc", "abc"};
    CHECK_STR_EQ(longestCommonPrefix(a4, 3), "abc");

    char *a5[] = {"", "b"};
    CHECK_STR_EQ(longestCommonPrefix(a5, 2), "");

    CHECK_STR_EQ(longestCommonPrefix(a5, 0), "");

    char *a6[] = {"prefix", "pre", "prelude", "present"};
    CHECK_STR_EQ(longestCommonPrefix(a6, 4), "pre");

    puts("14. Longest Common Prefix: OK");
    return 0;
}
