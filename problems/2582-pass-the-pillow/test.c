#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int passThePillow(int n, int time);

int main(void)
{
    CHECK_EQ_INT(passThePillow(4, 5), 2);
    CHECK_EQ_INT(passThePillow(3, 2), 3);
    CHECK_EQ_INT(passThePillow(3, 3), 2);
    CHECK_EQ_INT(passThePillow(4, 0), 1);
    CHECK_EQ_INT(passThePillow(1, 100), 1);
    CHECK_EQ_INT(passThePillow(2, 1), 2);
    CHECK_EQ_INT(passThePillow(4, 100), 3);
    CHECK_EQ_INT(passThePillow(5, 4), 5);

    puts("2582. Pass the Pillow: OK");
    return 0;
}
