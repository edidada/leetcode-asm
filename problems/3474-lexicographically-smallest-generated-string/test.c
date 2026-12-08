#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

char *generateString(char *str1, char *str2);

int main(void)
{
    CHECK_STR_EQ(generateString("TFTF", "ab"), "ababa");
    CHECK_STR_EQ(generateString("TFTF", "abc"), "");
    CHECK_STR_EQ(generateString("F", "d"), "a");
    CHECK_STR_EQ(generateString("F", "a"), "b");
    CHECK_STR_EQ(generateString("T", "a"), "a");
    CHECK_STR_EQ(generateString("TT", "aa"), "aaa");
    CHECK_STR_EQ(generateString("TF", "ab"), "aba");
    CHECK_STR_EQ(generateString("FT", "ab"), "aab");

    puts("3474. Lexicographically Smallest Generated String: OK");
    return 0;
}
