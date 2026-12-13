#include "leetcode.h"
#include "test_util.h"

bool validPalindrome(char *s);

int main(void)
{
    char a[] = "aba";
    CHECK(validPalindrome(a));

    char b[] = "abca";
    CHECK(validPalindrome(b));

    char c[] = "abc";
    CHECK(!validPalindrome(c));

    char d[] = "deeee";
    CHECK(validPalindrome(d));

    char e[] = "cbbcc";
    CHECK(validPalindrome(e));

    puts("680. Valid Palindrome II: OK");
    return 0;
}
