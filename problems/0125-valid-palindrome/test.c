#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char a[] = "A man, a plan, a canal: Panama";
    char b[] = "race a car";
    char c[] = " ";
    char d[] = "";
    char e[] = "0P";
    char f[] = "ab_a";
    char g[] = ".,";
    char h[] = "Was it a car or a cat I saw?";
    char i[] = "No 'x' in Nixon";

    CHECK(isPalindromeString(a));
    CHECK(!isPalindromeString(b));
    CHECK(isPalindromeString(c));
    CHECK(isPalindromeString(d));
    CHECK(!isPalindromeString(e));
    CHECK(isPalindromeString(f));
    CHECK(isPalindromeString(g));
    CHECK(isPalindromeString(h));
    CHECK(isPalindromeString(i));

    puts("125. Valid Palindrome: OK");
    return 0;
}
