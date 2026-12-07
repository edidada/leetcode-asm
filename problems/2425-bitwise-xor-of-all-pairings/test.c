#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int xorAllNums(int *nums1, int nums1Size, int *nums2, int nums2Size);

int main(void)
{
    int a1[] = {2, 1, 3};
    int b1[] = {10, 2, 5, 0};
    CHECK_EQ_INT(xorAllNums(a1, 3, b1, 4), 13);

    int a2[] = {1, 2};
    int b2[] = {3, 4};
    CHECK_EQ_INT(xorAllNums(a2, 2, b2, 2), 0);

    int a3[] = {1};
    int b3[] = {2, 3};
    CHECK_EQ_INT(xorAllNums(a3, 1, b3, 2), 1);

    int a4[] = {1, 2};
    int b4[] = {3};
    CHECK_EQ_INT(xorAllNums(a4, 2, b4, 1), 3);

    puts("2425. Bitwise XOR of All Pairings: OK");
    return 0;
}
