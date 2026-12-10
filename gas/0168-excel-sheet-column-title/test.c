#include "test_util.h"

char *convertToTitle(int columnNumber);

int main(void)
{
    CHECK_STR_EQ(convertToTitle(1), "A");
    CHECK_STR_EQ(convertToTitle(26), "Z");
    CHECK_STR_EQ(convertToTitle(28), "AB");
    CHECK_STR_EQ(convertToTitle(701), "ZY");
    CHECK_STR_EQ(convertToTitle(2147483647), "FXSHRXW");

    puts("168. Excel Sheet Column Title: OK");
    return 0;
}
