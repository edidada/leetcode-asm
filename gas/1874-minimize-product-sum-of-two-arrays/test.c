#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minProductSum(int *nums1, int *nums2, int n);

int main(void)
{
    int a1[] = {5, 3, 4, 2};
    int b1[] = {4, 2, 2, 5};
    CHECK_EQ_INT(minProductSum(a1, b1, 4), 40);

    int a2[] = {2, 1, 4, 5, 7};
    int b2[] = {3, 2, 4, 8, 6};
    CHECK_EQ_INT(minProductSum(a2, b2, 5), 65);

    int a3[] = {1, 1};
    int b3[] = {1, 1};
    CHECK_EQ_INT(minProductSum(a3, b3, 2), 2);

    int a4[] = {1, 2};
    int b4[] = {3, 4};
    CHECK_EQ_INT(minProductSum(a4, b4, 2), 10);

    int a5[] = {3, 1, 2};
    int b5[] = {9, 8, 7};
    CHECK_EQ_INT(minProductSum(a5, b5, 3), 1 * 9 + 2 * 8 + 3 * 7);

    puts("1874. Minimize Product Sum of Two Arrays: OK");
    return 0;
}
