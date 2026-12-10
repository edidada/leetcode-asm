#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long maximumSubsequenceCount(char *text, char *pattern);

int main(void)
{
    CHECK_EQ_INT(maximumSubsequenceCount("abdcdbc", "ac"), 4);
    CHECK_EQ_INT(maximumSubsequenceCount("aabb", "ab"), 6);
    CHECK_EQ_INT(maximumSubsequenceCount("aabbaa", "aa"), 10);
    CHECK_EQ_INT(maximumSubsequenceCount("abc", "ac"), 2);
    CHECK_EQ_INT(maximumSubsequenceCount("aaaa", "aa"), 10);
    CHECK_EQ_INT(maximumSubsequenceCount("ba", "ab"), 1);

    puts("2207. Maximize Number of Subsequences in a String: OK");
    return 0;
}
