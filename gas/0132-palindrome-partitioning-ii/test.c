#include "leetcode.h"
#include "test_util.h"

int minCut(char *s);

int main(void)
{
    CHECK_EQ_INT(minCut("aab"), 1);
    CHECK_EQ_INT(minCut("a"), 0);
    CHECK_EQ_INT(minCut("ab"), 1);
    CHECK_EQ_INT(minCut("abcba"), 0);
    CHECK_EQ_INT(minCut("aaab"), 1);
    CHECK_EQ_INT(minCut("ababababababababababababcbabababababababababababa"), 0);
    CHECK_EQ_INT(minCut("aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"), 0);

    puts("132. Palindrome Partitioning II: OK");
    return 0;
}