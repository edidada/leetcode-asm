#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *sortString(char *s);

int main(void)
{
    char s1[] = "aaaabbbbcccc";
    CHECK_STR_EQ(sortString(s1), "abccbaabccba");

    char s2[] = "rat";
    CHECK_STR_EQ(sortString(s2), "art");

    char s3[] = "leetcode";
    CHECK_STR_EQ(sortString(s3), "cdelotee");

    char s4[] = "ggggggg";
    CHECK_STR_EQ(sortString(s4), "ggggggg");

    char s5[] = "spo";
    CHECK_STR_EQ(sortString(s5), "ops");

    char s6[] = "a";
    CHECK_STR_EQ(sortString(s6), "a");

    char s7[] = "ba";
    CHECK_STR_EQ(sortString(s7), "ab");

    puts("1370. Increasing Decreasing String: OK");
    return 0;
}
