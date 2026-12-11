#include "test_util.h"

int minMovesToMakePalindrome(char *s);

int main(void)
{
    char a[] = "aabb";
    CHECK_EQ_INT(minMovesToMakePalindrome(a), 2);

    char b[] = "letelt";
    CHECK_EQ_INT(minMovesToMakePalindrome(b), 2);

    char c[] = "mamad";
    CHECK_EQ_INT(minMovesToMakePalindrome(c), 3);

    char d[] = "aaa";
    CHECK_EQ_INT(minMovesToMakePalindrome(d), 0);

    char e[] = "a";
    CHECK_EQ_INT(minMovesToMakePalindrome(e), 0);

    puts("2193. Minimum Number of Moves to Make Palindrome: OK");
    return 0;
}
