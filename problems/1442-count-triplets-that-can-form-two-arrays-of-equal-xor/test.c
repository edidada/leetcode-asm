#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countTriplets(int *arr, int arrSize);

int main(void)
{
    int a1[] = {2, 3, 1, 6, 7};
    CHECK_EQ_INT(countTriplets(a1, 5), 4);

    int a2[] = {1, 1, 1, 1, 1};
    CHECK_EQ_INT(countTriplets(a2, 5), 10);

    int a7[] = {1, 1, 1, 1};
    CHECK_EQ_INT(countTriplets(a7, 4), 6);

    int a3[] = {1, 3, 5, 7, 9};
    CHECK_EQ_INT(countTriplets(a3, 5), 3);

    int a4[] = {1};
    CHECK_EQ_INT(countTriplets(a4, 1), 0);

    int a5[] = {1, 2};
    CHECK_EQ_INT(countTriplets(a5, 2), 0);

    int a6[] = {0, 0, 0};
    CHECK_EQ_INT(countTriplets(a6, 3), 4);

    puts("1442. Count Triplets That Can Form Two Arrays of Equal XOR: OK");
    return 0;
}
