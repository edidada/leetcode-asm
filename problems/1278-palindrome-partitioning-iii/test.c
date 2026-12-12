#include "test_util.h"

int palindromePartition(char *s, int k);

int main(void)
{
    char a[] = "abc";
    CHECK_EQ_INT(palindromePartition(a, 2), 1);
    char b[] = "aabbc";
    CHECK_EQ_INT(palindromePartition(b, 3), 0);
    char c[] = "leetcode";
    CHECK_EQ_INT(palindromePartition(c, 8), 0);
    char d[] = "abcd";
    CHECK_EQ_INT(palindromePartition(d, 1), 2);
    puts("1278. Palindrome Partitioning III: OK");
    return 0;
}