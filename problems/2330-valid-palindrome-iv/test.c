#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

bool makePalindrome(char *s);

int main(void)
{
    char a1[] = "abcdba";
    CHECK(makePalindrome(a1));

    char a2[] = "aa";
    CHECK(makePalindrome(a2));

    char a3[] = "abcdef";
    CHECK(!makePalindrome(a3));

    char a4[] = "abca";
    CHECK(makePalindrome(a4));

    char a5[] = "z";
    CHECK(makePalindrome(a5));

    char a6[] = "abxcde";
    CHECK(!makePalindrome(a6));

    puts("2330. Valid Palindrome IV: OK");
    return 0;
}
