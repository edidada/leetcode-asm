#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *capitalizeTitle(char *title);

int main(void)
{
    char a1[] = "capiTalIze tHe titLe";
    CHECK_STR_EQ(capitalizeTitle(a1), "Capitalize The Title");

    char a2[] = "First leTTeR of EACH Word";
    CHECK_STR_EQ(capitalizeTitle(a2), "First Letter Of Each Word");

    char a3[] = "i lOve leetcode";
    CHECK_STR_EQ(capitalizeTitle(a3), "i Love Leetcode");

    char a4[] = "a";
    CHECK_STR_EQ(capitalizeTitle(a4), "a");

    char a5[] = "ab";
    CHECK_STR_EQ(capitalizeTitle(a5), "ab");

    char a6[] = "ABC";
    CHECK_STR_EQ(capitalizeTitle(a6), "Abc");

    char a7[] = "hello world";
    CHECK_STR_EQ(capitalizeTitle(a7), "Hello World");

    char a8[] = "THE quick BROWN fox";
    CHECK_STR_EQ(capitalizeTitle(a8), "The Quick Brown Fox");

    puts("2129. Capitalize the Title: OK");
    return 0;
}
