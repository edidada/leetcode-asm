#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *kWeakestRows(int **mat, int matSize, int *matColSize, int k, int *returnSize);

static void check_case(int **mat, int rows, int *cols, int k,
                       int *expected, int expected_size)
{
    int return_size = -1;
    int *result = kWeakestRows(mat, rows, cols, k, &return_size);
    CHECK_EQ_INT(return_size, expected_size);
    CHECK_INT_ARRAY(result, expected, expected_size);
}

int main(void)
{
    int r0[] = {1, 1, 0, 0, 0};
    int r1[] = {1, 1, 1, 1, 0};
    int r2[] = {1, 0, 0, 0, 0};
    int r3[] = {1, 1, 0, 0, 0};
    int r4[] = {1, 1, 1, 1, 1};
    int *m1[] = {r0, r1, r2, r3, r4};
    int c1[] = {5, 5, 5, 5, 5};
    int e1[] = {2, 0, 3};
    check_case(m1, 5, c1, 3, e1, 3);

    int e1b[] = {2, 0, 3, 1, 4};
    check_case(m1, 5, c1, 5, e1b, 5);

    int s0[] = {1, 0, 0, 0};
    int s1[] = {1, 1, 1, 1};
    int s2[] = {1, 0, 0, 0};
    int s3[] = {1, 0, 0, 0};
    int *m2[] = {s0, s1, s2, s3};
    int c2[] = {4, 4, 4, 4};
    int e2[] = {0, 2};
    check_case(m2, 4, c2, 2, e2, 2);

    int e2b[] = {0, 2, 3, 1};
    check_case(m2, 4, c2, 4, e2b, 4);

    puts("1337. The K Weakest Rows in a Matrix: OK");
    return 0;
}
