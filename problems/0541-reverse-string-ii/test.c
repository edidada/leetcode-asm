#include "test_util.h"

char *reverseStr(char *s, int k);

int main(void)
{
    char b1[] = "abcdefg";
    CHECK_STR_EQ(reverseStr(b1, 2), "bacdfeg");

    char b2[] = "abcd";
    CHECK_STR_EQ(reverseStr(b2, 2), "bacd");

    char b3[] = "abc";
    CHECK_STR_EQ(reverseStr(b3, 1), "abc");

    char b4[] = "abcdef";
    CHECK_STR_EQ(reverseStr(b4, 3), "cbadef");

    puts("541. Reverse String II: OK");
    return 0;
}
