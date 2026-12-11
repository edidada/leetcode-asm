#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int distanceTraveled(int mainTank, int additionalTank);

int main(void)
{
    CHECK_EQ_INT(distanceTraveled(5, 10), 60);
    CHECK_EQ_INT(distanceTraveled(1, 2), 10);
    CHECK_EQ_INT(distanceTraveled(10, 0), 100);
    CHECK_EQ_INT(distanceTraveled(9, 3), 110);
    CHECK_EQ_INT(distanceTraveled(4, 100), 40);
    CHECK_EQ_INT(distanceTraveled(0, 5), 0);
    CHECK_EQ_INT(distanceTraveled(20, 1), 210);
    CHECK_EQ_INT(distanceTraveled(100, 100), 1240);

    puts("2739. Total Distance Traveled: OK");
    return 0;
}
