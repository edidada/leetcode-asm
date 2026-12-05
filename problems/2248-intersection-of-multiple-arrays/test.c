#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *intersectionMulti(int **nums, int numsSize, int *numsColSize,
                       int *returnSize);

static void check_case(int **nums, int n, int *cols, int *expected,
                       int expected_size)
{
    int return_size = -1;
    int *result = intersectionMulti(nums, n, cols, &return_size);
    CHECK_EQ_INT(return_size, expected_size);
    CHECK_INT_ARRAY(result, expected, expected_size);
}

int main(void)
{
    int a1[] = {3, 1, 2, 4, 5};
    int a2[] = {1, 2, 3, 4};
    int a3[] = {3, 4, 5, 6};
    int *m1[] = {a1, a2, a3};
    int c1[] = {5, 4, 4};
    int e1[] = {3, 4};
    check_case(m1, 3, c1, e1, 2);

    int b1[] = {1, 2, 3};
    int b2[] = {4, 5, 6};
    int *m2[] = {b1, b2};
    int c2[] = {3, 3};
    check_case(m2, 2, c2, NULL, 0);

    int d1[] = {1, 2, 3};
    int d2[] = {1, 2, 3};
    int d3[] = {1, 2, 3};
    int *m3[] = {d1, d2, d3};
    int c3[] = {3, 3, 3};
    int e3[] = {1, 2, 3};
    check_case(m3, 3, c3, e3, 3);

    int f1[] = {1, 2};
    int f2[] = {2, 3};
    int *m4[] = {f1, f2};
    int c4[] = {2, 2};
    int e4[] = {2};
    check_case(m4, 2, c4, e4, 1);

    int g1[] = {1};
    int *m5[] = {g1};
    int c5[] = {1};
    int e5[] = {1};
    check_case(m5, 1, c5, e5, 1);

    puts("2248. Intersection of Multiple Arrays: OK");
    return 0;
}
