#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long minOperations(int *nums1, int nums1Size,
                        int *nums2, int nums2Size, int k);

int main(void)
{
    int a1[] = {4, 3, 1, 4};
    int a2[] = {1, 3, 7, 1};
    CHECK_EQ_INT(minOperations(a1, 4, a2, 4, 3), 2);

    int b1[] = {3, 8};
    int b2[] = {4, 6};
    CHECK_EQ_INT(minOperations(b1, 2, b2, 2, 1), -1);

    int c1[] = {1, 2};
    int c2[] = {1, 2};
    CHECK_EQ_INT(minOperations(c1, 2, c2, 2, 0), 0);

    int d1[] = {1, 2};
    int d2[] = {2, 1};
    CHECK_EQ_INT(minOperations(d1, 2, d2, 2, 0), -1);

    int e1[] = {7, 1};
    int e2[] = {1, 7};
    CHECK_EQ_INT(minOperations(e1, 2, e2, 2, 3), 2);

    int f1[] = {1, 1};
    int f2[] = {4, 4};
    CHECK_EQ_INT(minOperations(f1, 2, f2, 2, 3), -1);

    puts("2541. Minimum Operations to Make Array Equal II: OK");
    return 0;
}
