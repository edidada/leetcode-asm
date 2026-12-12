#include <stdbool.h>
#include "test_util.h"

bool buddyStrings(char *s, char *goal);

int main(void)
{
    CHECK_EQ_INT(buddyStrings("ab", "ba"), 1);
    CHECK_EQ_INT(buddyStrings("ab", "ab"), 0);
    CHECK_EQ_INT(buddyStrings("aa", "aa"), 1);
    CHECK_EQ_INT(buddyStrings("abcaa", "abcbb"), 0);
    CHECK_EQ_INT(buddyStrings("abcd", "badc"), 0);
    puts("859. Buddy Strings: OK");
    return 0;
}