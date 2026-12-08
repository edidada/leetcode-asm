#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int uniqueXorTriplets(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1};
    CHECK_EQ_INT(uniqueXorTriplets(a1, 1), 1);

    int a2[] = {7, 7, 7};
    CHECK_EQ_INT(uniqueXorTriplets(a2, 3), 1);

    int a3[] = {1, 2};
    CHECK_EQ_INT(uniqueXorTriplets(a3, 2), 2);

    int a4[] = {1, 2, 3};
    CHECK_EQ_INT(uniqueXorTriplets(a4, 3), 4);

    int a5[] = {1, 2, 4};
    CHECK_EQ_INT(uniqueXorTriplets(a5, 3), 4);

    int a6[] = {5, 6};
    CHECK_EQ_INT(uniqueXorTriplets(a6, 2), 2);

    int a7[] = {1, 1, 2};
    CHECK_EQ_INT(uniqueXorTriplets(a7, 3), 2);

    puts("3514. Number of Unique XOR Triplets II: OK");
    return 0;
}
