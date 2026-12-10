#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countGoodTriplets(int *arr, int arrSize, int a, int b, int c);

int main(void)
{
    int a1[] = {3, 0, 1, 1, 9, 7};
    CHECK_EQ_INT(countGoodTriplets(a1, 6, 7, 2, 3), 4);

    int a2[] = {1, 1, 2, 2, 3};
    CHECK_EQ_INT(countGoodTriplets(a2, 5, 0, 0, 1), 0);

    int a3[] = {0, 0, 0};
    CHECK_EQ_INT(countGoodTriplets(a3, 3, 0, 0, 0), 1);

    int a4[] = {1, 2, 3, 4};
    CHECK_EQ_INT(countGoodTriplets(a4, 4, 2, 1, 2), 2);

    int a5[] = {5};
    CHECK_EQ_INT(countGoodTriplets(a5, 1, 10, 10, 10), 0);

    int a6[] = {1, 10, 20, 30};
    CHECK_EQ_INT(countGoodTriplets(a6, 4, 1, 1, 1), 0);

    puts("1534. Count Good Triplets: OK");
    return 0;
}
