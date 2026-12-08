#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int specialTriplets(int *nums, int numsSize);

int main(void)
{
    int a1[] = {6, 3, 6};
    CHECK_EQ_INT(specialTriplets(a1, 3), 1);

    int a2[] = {0, 1, 0, 0};
    CHECK_EQ_INT(specialTriplets(a2, 4), 1);

    int a3[] = {8, 4, 2, 8, 4};
    CHECK_EQ_INT(specialTriplets(a3, 5), 2);

    int a4[] = {4, 2, 4};
    CHECK_EQ_INT(specialTriplets(a4, 3), 1);

    int a5[] = {1, 2, 3};
    CHECK_EQ_INT(specialTriplets(a5, 3), 0);

    int a6[] = {5, 0, 0, 0, 5};
    CHECK_EQ_INT(specialTriplets(a6, 5), 1);

    puts("3583. Count Special Triplets: OK");
    return 0;
}
