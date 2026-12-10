#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int countPoints(char *rings);

int main(void)
{
    char r1[] = "B0B6G0R6R0R6G9";
    CHECK_EQ_INT(countPoints(r1), 1);

    char r2[] = "B0R0G0R9R0B0G0";
    CHECK_EQ_INT(countPoints(r2), 1);

    char r3[] = "G4";
    CHECK_EQ_INT(countPoints(r3), 0);

    char r4[] = "R0G0B0";
    CHECK_EQ_INT(countPoints(r4), 1);

    char r5[] = "R0G0B0R1G1";
    CHECK_EQ_INT(countPoints(r5), 1);

    char r6[] = "R0G0B0R1G1B1";
    CHECK_EQ_INT(countPoints(r6), 2);

    char r7[] = "R0R0R0";
    CHECK_EQ_INT(countPoints(r7), 0);

    puts("2103. Rings and Rods: OK");
    return 0;
}
