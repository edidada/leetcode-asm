#include "leetcode.h"
#include "test_util.h"

char *getHint(char *secret, char *guess);

int main(void)
{
    char a[] = "1807", b[] = "7810";
    CHECK_STR_EQ(getHint(a, b), "1A3B");

    char c[] = "1123", d[] = "0111";
    CHECK_STR_EQ(getHint(c, d), "1A1B");

    char e[] = "1", f[] = "0";
    CHECK_STR_EQ(getHint(e, f), "0A0B");

    char g[] = "1111", h[] = "1111";
    CHECK_STR_EQ(getHint(g, h), "4A0B");

    char i[] = "1234", j[] = "4321";
    CHECK_STR_EQ(getHint(i, j), "0A4B");

    puts("299. Bulls and Cows: OK");
    return 0;
}
