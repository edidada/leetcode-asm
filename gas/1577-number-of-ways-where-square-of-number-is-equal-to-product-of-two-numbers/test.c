#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numTriplets(int *nums1, int nums1Size, int *nums2, int nums2Size);

int main(void)
{
    int a1[] = {7, 4};
    int b1[] = {5, 2, 8, 9};
    CHECK_EQ_INT(numTriplets(a1, 2, b1, 4), 1);

    int a2[] = {1, 1};
    int b2[] = {1, 1, 1};
    CHECK_EQ_INT(numTriplets(a2, 2, b2, 3), 9);

    int a3[] = {7, 7, 8, 3};
    int b3[] = {1, 2, 9, 7};
    CHECK_EQ_INT(numTriplets(a3, 4, b3, 4), 2);

    int a4[] = {4, 7, 9, 11, 23};
    int b4[] = {3, 5, 1024, 12, 18};
    CHECK_EQ_INT(numTriplets(a4, 5, b4, 5), 0);

    int a5[] = {1};
    int b5[] = {1};
    CHECK_EQ_INT(numTriplets(a5, 1, b5, 1), 0);

    int a6[] = {2};
    int b6[] = {1, 4};
    CHECK_EQ_INT(numTriplets(a6, 1, b6, 2), 1);

    int a7[] = {1, 1};
    int b7[] = {1, 1};
    CHECK_EQ_INT(numTriplets(a7, 2, b7, 2), 4);

    puts("1577. Number of Ways Where Square of Number Is Equal to Product of Two Numbers: OK");
    return 0;
}
