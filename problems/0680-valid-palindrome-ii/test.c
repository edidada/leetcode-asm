#include "leetcode.h"
#include "test_util.h"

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

    char f[] = "";
    CHECK(validPalindrome(f));

    char g[] = "a";
    CHECK(validPalindrome(g));

    puts("680. Valid Palindrome II: OK");
    return 0;
}
