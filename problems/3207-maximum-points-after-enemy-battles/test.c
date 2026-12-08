#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long maximumPoints(int *enemyEnergy, int enemyEnergySize, int currentEnergy);

int main(void)
{
    int a1[] = {3, 2, 2};
    int a2[] = {2};
    int a3[] = {3, 5, 6};
    int a4[] = {1, 2, 4, 8};
    int a5[] = {5};

    CHECK_EQ_INT(maximumPoints(a1, 3, 2), 3);
    CHECK_EQ_INT(maximumPoints(a2, 1, 10), 5);
    CHECK_EQ_INT(maximumPoints(a3, 3, 3), 4);
    CHECK_EQ_INT(maximumPoints(a4, 4, 3), 17);
    CHECK_EQ_INT(maximumPoints(a5, 1, 3), 0);

    puts("3207. Maximum Points After Enemy Battles: OK");
    return 0;
}
