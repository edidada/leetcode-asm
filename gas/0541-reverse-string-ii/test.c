#include "test_util.h"

char *reverseStr(char *s, int k);

int main(void)
{
    {
        char s[] = "abcdefg";
        CHECK_STR_EQ(reverseStr(s, 2), "bacdfeg");
    }
    {
        char s[] = "abcd";
        CHECK_STR_EQ(reverseStr(s, 2), "bacd");
    }
    {
        char s[] = "abc";
        CHECK_STR_EQ(reverseStr(s, 5), "cba");
    }
    {
        char s[] = "a";
        CHECK_STR_EQ(reverseStr(s, 1), "a");
    }

    puts("541. Reverse String II: OK");
    return 0;
}