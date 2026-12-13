#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a0[] = {1, 2, -1};
    int a1[] = {4, -1, 6};
    int a2[] = {7, 8, 9};
    int *mat[] = {a0, a1, a2};
    int cols[] = {3, 3, 3};
    int size = 0;
    int *cs = 0;
    int **res = modifiedMatrix(mat, 3, cols, &size, &cs);
    CHECK_EQ_INT(size, 3);
    CHECK_EQ_INT(cs[2], 3);
    int e0[] = {1, 2, 9};
    int e1[] = {4, 8, 6};
    int e2[] = {7, 8, 9};
    CHECK_INT_ARRAY(res[0], e0, 3);
    CHECK_INT_ARRAY(res[1], e1, 3);
    CHECK_INT_ARRAY(res[2], e2, 3);
    CHECK_EQ_INT(mat[0][2], -1);

    int b0[] = {-1};
    int *mat2[] = {b0};
    int cols2[] = {1};
    res = modifiedMatrix(mat2, 1, cols2, &size, &cs);
    CHECK_EQ_INT(size, 1);
    CHECK_EQ_INT(res[0][0], -1);

    int c0[] = {3, -1};
    int *mat3[] = {c0};
    int cols3[] = {2};
    res = modifiedMatrix(mat3, 1, cols3, &size, &cs);
    CHECK_EQ_INT(res[0][0], 3);
    CHECK_EQ_INT(res[0][1], -1);  /* 该列最大值就是 -1 本身 */

    puts("3033. Modify the Matrix: OK");
    return 0;
}