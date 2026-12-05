#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK(isPalindrome(121));
    CHECK(!isPalindrome(-121));
    CHECK(!isPalindrome(10));
    CHECK(isPalindrome(0));
    CHECK(isPalindrome(1));
    CHECK(isPalindrome(12321));
    CHECK(isPalindrome(1001));
    CHECK(!isPalindrome(1000021));
    CHECK(isPalindrome(2147447412));
    CHECK(!isPalindrome(2147483647));

    puts("9. Palindrome Number: OK");
    return 0;
}
