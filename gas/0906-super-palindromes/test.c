#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_EQ_INT(superpalindromesInRange("4", "1000"), 4);
    CHECK_EQ_INT(superpalindromesInRange("1", "2"), 1);
    CHECK_EQ_INT(superpalindromesInRange("2", "3"), 0);
    CHECK_EQ_INT(superpalindromesInRange("1", "1000000000000000000"), 70);
    puts("906. Super Palindromes: OK");
    return 0;
}