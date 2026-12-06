#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minFlips(char *target);

int main(void)
{
    char t1[] = "10111";
    CHECK_EQ_INT(minFlips(t1), 3);

    char t2[] = "101";
    CHECK_EQ_INT(minFlips(t2), 3);

    char t3[] = "00000";
    CHECK_EQ_INT(minFlips(t3), 0);

    char t4[] = "1111";
    CHECK_EQ_INT(minFlips(t4), 1);

    char t5[] = "001011101";
    CHECK_EQ_INT(minFlips(t5), 5);

    char t6[] = "0";
    CHECK_EQ_INT(minFlips(t6), 0);

    puts("1529. Minimum Suffix Flips: OK");
    return 0;
}
