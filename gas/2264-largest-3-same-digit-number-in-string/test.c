#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *largestGoodInteger(char *num);

int main(void)
{
    char a1[] = "6777133339";
    CHECK_STR_EQ(largestGoodInteger(a1), "777");

    char a2[] = "2300019";
    CHECK_STR_EQ(largestGoodInteger(a2), "000");

    char a3[] = "42352338";
    CHECK_STR_EQ(largestGoodInteger(a3), "");

    char a4[] = "111";
    CHECK_STR_EQ(largestGoodInteger(a4), "111");

    char a5[] = "999000";
    CHECK_STR_EQ(largestGoodInteger(a5), "999");

    char a6[] = "000999";
    CHECK_STR_EQ(largestGoodInteger(a6), "999");

    puts("2264. Largest 3-Same-Digit Number in String: OK");
    return 0;
}
