#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int removePalindromeSub(char *s);

int main(void)
{
    CHECK_EQ_INT(removePalindromeSub("ababa"), 1);
    CHECK_EQ_INT(removePalindromeSub("abb"), 2);
    CHECK_EQ_INT(removePalindromeSub("baabb"), 2);
    CHECK_EQ_INT(removePalindromeSub(""), 0);
    CHECK_EQ_INT(removePalindromeSub("a"), 1);
    CHECK_EQ_INT(removePalindromeSub("ab"), 2);
    CHECK_EQ_INT(removePalindromeSub("aa"), 1);
    CHECK_EQ_INT(removePalindromeSub("abba"), 1);
    CHECK_EQ_INT(removePalindromeSub("aabbaa"), 1);
    CHECK_EQ_INT(removePalindromeSub("aabb"), 2);

    puts("1332. Remove Palindromic Subsequences: OK");
    return 0;
}
