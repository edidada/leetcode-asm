#include "test_util.h"

char *maskPII(char *s);

int main(void)
{
    char a[] = "LeetCode@LeetCode.com";
    CHECK_STR_EQ(maskPII(a), "l*****e@leetcode.com");
    char b[] = "AB@qq.com";
    CHECK_STR_EQ(maskPII(b), "a*****b@qq.com");
    char c[] = "1(234)567-890";
    CHECK_STR_EQ(maskPII(c), "***-***-7890");
    char d[] = "86-(10)12345678";
    CHECK_STR_EQ(maskPII(d), "+**-***-***-5678");
    puts("831. Masking Personal Information: OK");
    return 0;
}