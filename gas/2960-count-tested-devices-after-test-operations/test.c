#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countTestedDevices(int *batteryPercentages, int batteryPercentagesSize);

int main(void)
{
    int a1[] = {1, 1, 2, 1, 3};
    CHECK_EQ_INT(countTestedDevices(a1, 5), 3);

    int a2[] = {0, 1, 2};
    CHECK_EQ_INT(countTestedDevices(a2, 3), 2);

    int a3[] = {0, 0};
    CHECK_EQ_INT(countTestedDevices(a3, 2), 0);

    int a4[] = {1, 2, 3};
    CHECK_EQ_INT(countTestedDevices(a4, 3), 3);

    int a5[] = {5};
    CHECK_EQ_INT(countTestedDevices(a5, 1), 1);

    int a6[] = {0};
    CHECK_EQ_INT(countTestedDevices(a6, 1), 0);

    puts("2960. Count Tested Devices After Test Operations: OK");
    return 0;
}
