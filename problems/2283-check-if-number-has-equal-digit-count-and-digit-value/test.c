#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool digitCount(char *num);

int main(void)
{
    char a1[] = "1210";
    CHECK(digitCount(a1));

    char a2[] = "030";
    CHECK(!digitCount(a2));

    char a3[] = "0";
    CHECK(!digitCount(a3));

    char a4[] = "1";
    CHECK(!digitCount(a4));

    char a5[] = "1210";
    CHECK(digitCount(a5));

    char a6[] = "2020";
    CHECK(digitCount(a6));

    char a7[] = "21200";
    CHECK(digitCount(a7));

    puts("2283. Check if Number Has Equal Digit Count and Digit Value: OK");
    return 0;
}
