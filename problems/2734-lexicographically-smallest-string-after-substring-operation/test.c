#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

char *smallestString(char *s);

int main(void)
{
    char s1[] = "cbabc";
    CHECK_STR_EQ(smallestString(s1), "baabc");

    char s2[] = "acbbc";
    CHECK_STR_EQ(smallestString(s2), "abaab");

    char s3[] = "leetcode";
    CHECK_STR_EQ(smallestString(s3), "kddsbncd");

    char s4[] = "a";
    CHECK_STR_EQ(smallestString(s4), "z");

    char s5[] = "aaa";
    CHECK_STR_EQ(smallestString(s5), "aaz");

    char s6[] = "abc";
    CHECK_STR_EQ(smallestString(s6), "aab");

    char s7[] = "b";
    CHECK_STR_EQ(smallestString(s7), "a");

    puts("2734. Lexicographically Smallest String After Substring Operation: OK");
    return 0;
}
