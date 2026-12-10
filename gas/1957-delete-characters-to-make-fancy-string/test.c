#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

char *makeFancyString(char *s);

int main(void)
{
    char s1[] = "leeetcode";
    CHECK_STR_EQ(makeFancyString(s1), "leetcode");

    char s2[] = "aaabaaaa";
    CHECK_STR_EQ(makeFancyString(s2), "aabaa");

    char s3[] = "aab";
    CHECK_STR_EQ(makeFancyString(s3), "aab");

    char s4[] = "aaa";
    CHECK_STR_EQ(makeFancyString(s4), "aa");

    char s5[] = "a";
    CHECK_STR_EQ(makeFancyString(s5), "a");

    char s6[] = "aaaabbbbcccc";
    CHECK_STR_EQ(makeFancyString(s6), "aabbcc");

    puts("1957. Delete Characters to Make Fancy String: OK");
    return 0;
}
