#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool strongPasswordCheckerII(char *password);

int main(void)
{
    char a1[] = "IloveLe3tcode!";
    CHECK(strongPasswordCheckerII(a1));

    char a2[] = "Me+You--IsMyDream";
    CHECK(!strongPasswordCheckerII(a2));

    char a3[] = "1aB!";
    CHECK(!strongPasswordCheckerII(a3));

    char a4[] = "Abcdefg1";
    CHECK(!strongPasswordCheckerII(a4));

    char a5[] = "aA0!aA0!";
    CHECK(strongPasswordCheckerII(a5));

    char a6[] = "abcdEF12!";
    CHECK(strongPasswordCheckerII(a6));

    char a7[] = "Aa1!Aa1!";
    CHECK(strongPasswordCheckerII(a7));

    char a8[] = "aaaaAAAA1111!!!!";
    CHECK(!strongPasswordCheckerII(a8));

    puts("2299. Strong Password Checker II: OK");
    return 0;
}
