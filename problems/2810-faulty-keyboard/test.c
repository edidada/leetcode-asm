#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *finalString(char *s);

int main(void)
{
    char a1[] = "string";
    CHECK_STR_EQ(finalString(a1), "string");

    char a2[] = "poiinter";
    CHECK_STR_EQ(finalString(a2), "ponter");

    char a3[] = "i";
    CHECK_STR_EQ(finalString(a3), "");

    char a4[] = "ii";
    CHECK_STR_EQ(finalString(a4), "");

    char a5[] = "abc";
    CHECK_STR_EQ(finalString(a5), "abc");

    char a6[] = "abi";
    CHECK_STR_EQ(finalString(a6), "ba");

    char a7[] = "aib";
    CHECK_STR_EQ(finalString(a7), "ab");

    char a8[] = "iabc";
    CHECK_STR_EQ(finalString(a8), "abc");

    puts("2810. Faulty Keyboard: OK");
    return 0;
}
