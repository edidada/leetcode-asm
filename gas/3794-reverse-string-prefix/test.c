#include "test_util.h"

char *reversePrefix(char *s, int k);

int main(void)
{
    static char a[16];
    static char b[16];
    static char c[16];

    strcpy(a, "abcd");
    strcpy(b, "xyz");
    strcpy(c, "hey");

    CHECK_STR_EQ(reversePrefix(a, 2), "bacd");
    CHECK_STR_EQ(reversePrefix(b, 3), "zyx");
    CHECK_STR_EQ(reversePrefix(c, 1), "hey");

    puts("3794. Reverse String Prefix: OK");
    return 0;
}
