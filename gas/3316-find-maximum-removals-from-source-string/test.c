#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxRemovals(char *source, char *pattern, int *targetIndices,
                int targetIndicesSize);

int main(void)
{
    int t1[] = {0, 1};
    CHECK_EQ_INT(maxRemovals("abcd", "abcd", t1, 2), 0);

    int t2[] = {0, 2};
    CHECK_EQ_INT(maxRemovals("abba", "ab", t2, 2), 1);

    int t3[] = {0, 1};
    CHECK_EQ_INT(maxRemovals("aab", "ab", t3, 2), 1);

    int t4[] = {0, 1, 2};
    CHECK_EQ_INT(maxRemovals("abc", "abc", t4, 3), 0);

    int t5[] = {0, 1, 4};
    CHECK_EQ_INT(maxRemovals("aabca", "abc", t5, 3), 2);

    int t6[] = {1, 3};
    CHECK_EQ_INT(maxRemovals("abcde", "ace", t6, 2), 2);

    int t7[] = {1};
    CHECK_EQ_INT(maxRemovals("abc", "ac", t7, 1), 1);

    puts("3316. Find Maximum Removals From Source String: OK");
    return 0;
}
