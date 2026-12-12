#include "test_util.h"

int minimumSwap(char *s1, char *s2);

int main(void)
{
    char a1[] = "xx", a2[] = "yy";
    CHECK_EQ_INT(minimumSwap(a1, a2), 1);

    char b1[] = "xy", b2[] = "yx";
    CHECK_EQ_INT(minimumSwap(b1, b2), 2);

    char c1[] = "xx", c2[] = "xy";
    CHECK_EQ_INT(minimumSwap(c1, c2), -1);

    char d1[] = "xyxyyx", d2[] = "yxyxxy";
    CHECK_EQ_INT(minimumSwap(d1, d2), 4);
    puts("1247. Minimum Swaps to Make Strings Equal: OK");
    return 0;
}