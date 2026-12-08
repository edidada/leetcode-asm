#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minSensors(int n, int m, int k);

int main(void)
{
    CHECK_EQ_INT(minSensors(5, 5, 1), 4);
    CHECK_EQ_INT(minSensors(2, 2, 2), 1);
    CHECK_EQ_INT(minSensors(3, 4, 0), 12);
    CHECK_EQ_INT(minSensors(1, 1, 0), 1);
    CHECK_EQ_INT(minSensors(5, 6, 2), 2);
    CHECK_EQ_INT(minSensors(10, 10, 2), 4);
    CHECK_EQ_INT(minSensors(1000, 1000, 1000), 1);

    puts("3648. Minimum Sensors to Cover Grid: OK");
    return 0;
}
