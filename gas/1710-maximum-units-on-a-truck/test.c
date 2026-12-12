#include <stdbool.h>
#include "test_util.h"

int maximumUnits(int **boxTypes, int boxTypesSize, int *boxTypesColSize, int truckSize);

int main(void)
{
    int a0[2] = {1, 3};
    int a1[2] = {2, 2};
    int a2[2] = {3, 1};
    int *bt[3] = {a0, a1, a2};
    int cs[3] = {2, 2, 2};
    CHECK_EQ_INT(maximumUnits(bt, 3, cs, 4), 8);

    int b0[2] = {5, 10};
    int b1[2] = {2, 5};
    int b2[2] = {3, 7};
    int *bt2[3] = {b0, b1, b2};
    int cs2[3] = {2, 2, 2};
    CHECK_EQ_INT(maximumUnits(bt2, 3, cs2, 10), 91 - 10);

    int c0[2] = {1, 1};
    int *bt3[1] = {c0};
    int cs3[1] = {2};
    CHECK_EQ_INT(maximumUnits(bt3, 1, cs3, 0), 0);

    puts("1710. Maximum Units on a Truck: OK");
    return 0;
}