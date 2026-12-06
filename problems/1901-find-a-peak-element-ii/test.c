#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *findPeakGrid(int **mat, int matSize, int *matColSize, int *returnSize);

static void check_case(int **mat, int matSize, int *col_sizes,
                       int er, int ec)
{
    int return_size = -1;
    int expected[] = {er, ec};
    int *result = findPeakGrid(mat, matSize, col_sizes, &return_size);
    CHECK_EQ_INT(return_size, 2);
    CHECK_INT_ARRAY(result, expected, 2);
}

int main(void)
{
    int m1[3][3] = {{1, 2, 3}, {4, 5, 6}, {7, 8, 9}};
    int *mat1[] = {m1[0], m1[1], m1[2]};
    int c1[] = {3, 3, 3};
    check_case(mat1, 3, c1, 2, 2);

    int m2[1][1] = {{5}};
    int *mat2[] = {m2[0]};
    int c2[] = {1};
    check_case(mat2, 1, c2, 0, 0);

    int m3[2][2] = {{1, 4}, {3, 2}};
    int *mat3[] = {m3[0], m3[1]};
    int c3[] = {2, 2};
    check_case(mat3, 2, c3, 1, 0);

    int m4[2][2] = {{1, 2}, {3, 4}};
    int *mat4[] = {m4[0], m4[1]};
    int c4[] = {2, 2};
    check_case(mat4, 2, c4, 1, 1);

    puts("1901. Find a Peak Element II: OK");
    return 0;
}
