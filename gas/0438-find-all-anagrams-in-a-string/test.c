#include "leetcode.h"
#include "test_util.h"

int *findAnagrams(char *s, char *p, int *returnSize);

int main(void)
{
    int n;
    {
        int *r = findAnagrams("cbaebabacd", "abc", &n);
        int e[] = {0, 6};
        CHECK_EQ_INT(n, 2);
        CHECK_INT_ARRAY(r, e, 2);
    }
    {
        int *r = findAnagrams("abab", "ab", &n);
        int e[] = {0, 1, 2};
        CHECK_EQ_INT(n, 3);
        CHECK_INT_ARRAY(r, e, 3);
    }
    {
        int *r = findAnagrams("a", "ab", &n);
        CHECK_EQ_INT(n, 0);
        (void)r;
    }
    puts("438. Find All Anagrams in a String: OK");
    return 0;
}