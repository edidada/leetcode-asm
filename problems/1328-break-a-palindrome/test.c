#include "test_util.h"

char *breakPalindrome(char *palindrome);

int main(void)
{
    char a[] = "abccba";
    CHECK_STR_EQ(breakPalindrome(a), "aaccba");
    char b[] = "a";
    CHECK_STR_EQ(breakPalindrome(b), "");
    char c[] = "aa";
    CHECK_STR_EQ(breakPalindrome(c), "ab");
    char d[] = "aba";
    CHECK_STR_EQ(breakPalindrome(d), "abb");
    puts("1328. Break a Palindrome: OK");
    return 0;
}