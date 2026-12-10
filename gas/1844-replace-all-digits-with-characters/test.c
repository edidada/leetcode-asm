#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

char *replaceDigits(char *s);

int main(void)
{
    char a1[] = "a1c1e1";
    CHECK_STR_EQ(replaceDigits(a1), "abcdef");

    char a2[] = "a1b2c3d4e";
    CHECK_STR_EQ(replaceDigits(a2), "abbdcfdhe");

    char a3[] = "a1";
    CHECK_STR_EQ(replaceDigits(a3), "ab");

    char a4[] = "a9";
    CHECK_STR_EQ(replaceDigits(a4), "aj");

    char a5[] = "b0";
    CHECK_STR_EQ(replaceDigits(a5), "bb");

    char a6[] = "m5";
    CHECK_STR_EQ(replaceDigits(a6), "mr");

    char a7[] = "a1b2c3";
    CHECK_STR_EQ(replaceDigits(a7), "abbdcf");

    char a8[] = "k3";
    CHECK_STR_EQ(replaceDigits(a8), "kn");

    char a9[] = "q0w0e0";
    CHECK_STR_EQ(replaceDigits(a9), "qqwwee");

    puts("1844. Replace All Digits with Characters: OK");
    return 0;
}
