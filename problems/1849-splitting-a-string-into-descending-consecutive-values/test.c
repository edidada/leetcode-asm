#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool splitString(char *s);

int main(void)
{
    char a1[] = "1234";
    CHECK(!splitString(a1));

    char a2[] = "050043";
    CHECK(splitString(a2));

    char a3[] = "9080701";
    CHECK(!splitString(a3));

    char a4[] = "10099";
    CHECK(splitString(a4));

    char a5[] = "1000";
    CHECK(!splitString(a5));

    char a6[] = "10";
    CHECK(splitString(a6));

    char a7[] = "4321";
    CHECK(splitString(a7));

    char a8[] = "123";
    CHECK(!splitString(a8));

    puts("1849. Splitting a String Into Descending Consecutive Values: OK");
    return 0;
}
