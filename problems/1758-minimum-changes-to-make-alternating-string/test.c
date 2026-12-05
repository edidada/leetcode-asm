#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int minOperationsString(char *s);

int main(void)
{
    char a1[] = "0100";
    CHECK_EQ_INT(minOperationsString(a1), 1);

    char a2[] = "10";
    CHECK_EQ_INT(minOperationsString(a2), 0);

    char a3[] = "1111";
    CHECK_EQ_INT(minOperationsString(a3), 2);

    char a4[] = "0";
    CHECK_EQ_INT(minOperationsString(a4), 0);

    char a5[] = "1110";
    CHECK_EQ_INT(minOperationsString(a5), 1);

    char a6[] = "1001";
    CHECK_EQ_INT(minOperationsString(a6), 2);

    char a7[] = "01010101";
    CHECK_EQ_INT(minOperationsString(a7), 0);

    char a8[] = "10101010";
    CHECK_EQ_INT(minOperationsString(a8), 0);

    puts("1758. Minimum Changes To Make Alternating String: OK");
    return 0;
}
