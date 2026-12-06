#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxDistance(int *nums1, int nums1Size, int *nums2, int nums2Size);

int main(void)
{
    int a1[] = {55, 30, 5, 4, 2};
    int b1[] = {100, 20, 10, 10, 5};
    CHECK_EQ_INT(maxDistance(a1, 5, b1, 5), 2);

    int a2[] = {2, 2, 2};
    int b2[] = {10, 10, 1};
    CHECK_EQ_INT(maxDistance(a2, 3, b2, 3), 1);

    int a3[] = {30, 29, 19, 5};
    int b3[] = {25, 25, 25, 25, 25};
    CHECK_EQ_INT(maxDistance(a3, 4, b3, 5), 2);

    int a4[] = {1};
    int b4[] = {1};
    CHECK_EQ_INT(maxDistance(a4, 1, b4, 1), 0);

    int a5[] = {5, 4};
    int b5[] = {3, 2};
    CHECK_EQ_INT(maxDistance(a5, 2, b5, 2), 0);

    puts("1855. Maximum Distance Between a Pair of Values: OK");
    return 0;
}
