#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *findKDistantIndices(int *nums, int numsSize, int key, int k,
                         int *returnSize);

static void check(int *nums, int n, int key, int k,
                  int *expected, int expected_size)
{
    int return_size = -1;
    int *result = findKDistantIndices(nums, n, key, k, &return_size);
    CHECK_EQ_INT(return_size, expected_size);
    CHECK_INT_ARRAY(result, expected, expected_size);
}

int main(void)
{
    int a1[] = {3, 4, 9, 1, 3, 9, 5};
    int e1[] = {1, 2, 3, 4, 5, 6};
    check(a1, 7, 9, 1, e1, 6);

    int a2[] = {2, 2, 2, 3, 2, 3, 2, 2, 2};
    int e2[] = {1, 2, 3, 4, 5, 6, 7};
    check(a2, 9, 3, 2, e2, 7);

    int a3[] = {1, 2, 3};
    int e3[] = {0};
    check(a3, 3, 9, 1, e3, 0);

    int a4[] = {5, 1, 5};
    int e4[] = {0, 2};
    check(a4, 3, 5, 0, e4, 2);

    int a5[] = {5, 1, 5};
    int e5[] = {0, 1, 2};
    check(a5, 3, 5, 1, e5, 3);

    puts("2200. Find All K-Distant Indices in an Array: OK");
    return 0;
}
