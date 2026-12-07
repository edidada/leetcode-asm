#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool isValid(char *word);

int main(void)
{
    char a1[] = "234Adas";
    CHECK(isValid(a1));

    char a2[] = "b3";
    CHECK(!isValid(a2));

    char a3[] = "a3$e";
    CHECK(!isValid(a3));

    char a4[] = "AhI";
    CHECK(isValid(a4));

    char a5[] = "bcd";
    CHECK(!isValid(a5));

    char a6[] = "aei";
    CHECK(!isValid(a6));

    char a7[] = "123";
    CHECK(!isValid(a7));

    char a8[] = "A1b";
    CHECK(isValid(a8));

    puts("3136. Valid Word: OK");
    return 0;
}
