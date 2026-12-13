#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char a[] = "abc";
    CHECK_EQ_INT(countSubstrings(a), 3);

    char b[] = "aaa";
    CHECK_EQ_INT(countSubstrings(b), 6);

    char c[] = "abba";
    CHECK_EQ_INT(countSubstrings(c), 6);

    char d[] = "a";
    CHECK_EQ_INT(countSubstrings(d), 1);

    char e[] = "aaaaa";
    CHECK_EQ_INT(countSubstrings(e), 15);

    puts("647. Palindromic Substrings: OK");
    return 0;
}