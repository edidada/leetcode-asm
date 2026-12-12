#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long maxEnergyBoost(int *energyDrinkA, int aSize, int *energyDrinkB,
                         int bSize);

int main(void)
{
    int a1[] = {1, 3, 1};
    int b1[] = {3, 1, 1};
    CHECK_EQ_INT(maxEnergyBoost(a1, 3, b1, 3), 5);

    int a2[] = {4, 1, 1};
    int b2[] = {1, 1, 4};
    CHECK_EQ_INT(maxEnergyBoost(a2, 3, b2, 3), 8);

    int a3[] = {1, 2, 3};
    int b3[] = {3, 2, 1};
    CHECK_EQ_INT(maxEnergyBoost(a3, 3, b3, 3), 6);

    int a4[] = {5};
    int b4[] = {2};
    CHECK_EQ_INT(maxEnergyBoost(a4, 1, b4, 1), 5);

    int a5[] = {1, 1};
    int b5[] = {2, 2};
    CHECK_EQ_INT(maxEnergyBoost(a5, 2, b5, 2), 4);

    int a6[] = {4, 1, 1};
    int b6[] = {1, 1, 3};
    CHECK_EQ_INT(maxEnergyBoost(a6, 3, b6, 3), 7);

    int a7[] = {1, 1, 1};
    int b7[] = {100, 100, 1};
    CHECK_EQ_INT(maxEnergyBoost(a7, 3, b7, 3), 201);

    puts("3259. Maximum Energy Boost From Two Drinks: OK");
    return 0;
}
