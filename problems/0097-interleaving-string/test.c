#include "test_util.h"

int isInterleave(char *s1, char *s2, char *s3);

int main(void)
{
    CHECK_EQ_INT(isInterleave("aabcc", "dbbca", "aadbbcbcac"), 1);
    CHECK_EQ_INT(isInterleave("aabcc", "dbbca", "aadbbbaccc"), 0);
    CHECK_EQ_INT(isInterleave("", "", ""), 1);
    CHECK_EQ_INT(isInterleave("a", "", "a"), 1);
    CHECK_EQ_INT(isInterleave("", "b", "b"), 1);
    CHECK_EQ_INT(isInterleave("ab", "cd", "abcd"), 1);
    CHECK_EQ_INT(isInterleave("ab", "cd", "acdb"), 1);
    CHECK_EQ_INT(isInterleave("ab", "cd", "abcdx"), 0);

    puts("97. Interleaving String: OK");
    return 0;
}
