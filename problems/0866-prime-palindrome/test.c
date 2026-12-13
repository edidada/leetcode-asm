#include "leetcode.h"
#include "test_util.h"

int primePalindrome(int n);

int main(void)
{
    CHECK_EQ_INT(primePalindrome(6), 7);
    CHECK_EQ_INT(primePalindrome(8), 11);
    CHECK_EQ_INT(primePalindrome(13), 101);
    CHECK_EQ_INT(primePalindrome(1), 2);
    CHECK_EQ_INT(primePalindrome(2), 2);
    CHECK_EQ_INT(primePalindrome(11), 11);
    CHECK_EQ_INT(primePalindrome(100), 101);
    puts("866. Prime Palindrome: OK");
    return 0;
}