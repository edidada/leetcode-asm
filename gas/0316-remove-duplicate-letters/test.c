#include "test_util.h"

char *removeDuplicateLetters(char *s);

int main(void)
{
    CHECK_STR_EQ(removeDuplicateLetters("bcabc"), "abc");
    CHECK_STR_EQ(removeDuplicateLetters("cbacdcbc"), "acdb");
    CHECK_STR_EQ(removeDuplicateLetters("abacb"), "abc");
    CHECK_STR_EQ(removeDuplicateLetters("a"), "a");

    puts("316. Remove Duplicate Letters: OK");
    return 0;
}