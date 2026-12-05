#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *removeTrailingZeros(char *num);

int main(void)
{
    char a1[] = "51230100";
    CHECK_STR_EQ(removeTrailingZeros(a1), "512301");

    char a2[] = "123";
    CHECK_STR_EQ(removeTrailingZeros(a2), "123");

    char a3[] = "1000";
    CHECK_STR_EQ(removeTrailingZeros(a3), "1");

    char a4[] = "0";
    CHECK_STR_EQ(removeTrailingZeros(a4), "0");

    char a5[] = "10";
    CHECK_STR_EQ(removeTrailingZeros(a5), "1");

    char a6[] = "1000000000000";
    CHECK_STR_EQ(removeTrailingZeros(a6), "1");

    puts("2710. Remove Trailing Zeros From a String: OK");
    return 0;
}
