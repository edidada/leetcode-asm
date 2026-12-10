#include "test_util.h"

int strStr(char *haystack, char *needle);

int main(void)
{
    CHECK_EQ_INT(strStr("sadbutsad", "sad"), 0);
    CHECK_EQ_INT(strStr("leetcode", "leeto"), -1);
    CHECK_EQ_INT(strStr("mississippi", "issip"), 4);
    CHECK_EQ_INT(strStr("a", "a"), 0);
    CHECK_EQ_INT(strStr("abc", ""), 0);
    CHECK_EQ_INT(strStr("", ""), 0);

    puts("28. Find the Index of the First Occurrence in a String: OK");
    return 0;
}
