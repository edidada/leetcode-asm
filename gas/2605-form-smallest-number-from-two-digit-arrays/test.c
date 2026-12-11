#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minNumber(int *nums1, int nums1Size, int *nums2, int nums2Size);

int main(void)
{
    int a1[] = {4, 1, 3};
    int b1[] = {5, 7};
    CHECK_EQ_INT(minNumber(a1, 3, b1, 2), 15);

    int a2[] = {3, 5, 2, 6};
    int b2[] = {3, 1, 7};
    CHECK_EQ_INT(minNumber(a2, 4, b2, 3), 3);

    int a3[] = {1, 2, 3, 4};
    int b3[] = {5, 6, 7, 8};
    CHECK_EQ_INT(minNumber(a3, 4, b3, 4), 15);

    int a4[] = {9};
    int b4[] = {8};
    CHECK_EQ_INT(minNumber(a4, 1, b4, 1), 89);

    int a5[] = {6, 4};
    int b5[] = {5, 2};
    CHECK_EQ_INT(minNumber(a5, 2, b5, 2), 24);

    int a6[] = {7, 7};
    int b6[] = {7, 8};
    CHECK_EQ_INT(minNumber(a6, 2, b6, 2), 7);

    puts("2605. Form Smallest Number From Two Digit Arrays: OK");
    return 0;
}
