#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int uniqueXorTriplets(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1};
    CHECK_EQ_INT(uniqueXorTriplets(a1, 1), 1);

    int a2[] = {1, 2};
    CHECK_EQ_INT(uniqueXorTriplets(a2, 2), 2);

    int a3[] = {3, 1, 2};
    CHECK_EQ_INT(uniqueXorTriplets(a3, 3), 4);

    int a4[] = {1, 2, 3, 4};
    CHECK_EQ_INT(uniqueXorTriplets(a4, 4), 8);

    int a5[] = {5, 3, 1, 2, 4};
    CHECK_EQ_INT(uniqueXorTriplets(a5, 5), 8);

    int a6[] = {1, 2, 3, 4, 5, 6, 7, 8};
    CHECK_EQ_INT(uniqueXorTriplets(a6, 8), 16);

    puts("3513. Number of Unique XOR Triplets I: OK");
    return 0;
}
