#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char a1[] = "11";
    char b1[] = "123";
    CHECK_STR_EQ(addStrings(a1, b1), "134");

    char a2[] = "456";
    char b2[] = "77";
    CHECK_STR_EQ(addStrings(a2, b2), "533");

    char a3[] = "0";
    char b3[] = "0";
    CHECK_STR_EQ(addStrings(a3, b3), "0");

    char a4[] = "999";
    char b4[] = "1";
    CHECK_STR_EQ(addStrings(a4, b4), "1000");

    char a5[] = "1";
    char b5[] = "9";
    CHECK_STR_EQ(addStrings(a5, b5), "10");

    puts("415. Add Strings: OK");
    return 0;
}
