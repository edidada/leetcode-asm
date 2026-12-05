#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char s1[] = "hello";
    reverseString(s1, 5);
    CHECK_STR_EQ(s1, "olleh");

    char s2[] = "Hannah";
    reverseString(s2, 6);
    CHECK_STR_EQ(s2, "hannaH");

    char s3[] = "a";
    reverseString(s3, 1);
    CHECK_STR_EQ(s3, "a");

    char s4[] = "ab";
    reverseString(s4, 2);
    CHECK_STR_EQ(s4, "ba");

    char s5[] = "";
    reverseString(s5, 0);
    CHECK_STR_EQ(s5, "");

    puts("344. Reverse String: OK");
    return 0;
}
