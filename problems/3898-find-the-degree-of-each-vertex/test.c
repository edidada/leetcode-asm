#include <stdbool.h>
#include "test_util.h"

int *findDegrees(int **matrix, int matrixSize, int *matrixColSize, int *returnSize);

int main(void)
{
    int r0[] = {0, 1, 0};
    int r1[] = {1, 0, 1};
    int r2[] = {0, 1, 0};
    int *m[] = {r0, r1, r2};
    int cs[] = {3, 3, 3};
    int n = 0;
    int *d = findDegrees(m, 3, cs, &n);
    int e[] = {1, 2, 1};
    CHECK_EQ_INT(n, 3);
    CHECK_INT_ARRAY(d, e, 3);

    int r3[] = {0, 0};
    int r4[] = {0, 0};
    int *m2[] = {r3, r4};
    int cs2[] = {2, 2};
    int n2 = 0;
    int *d2 = findDegrees(m2, 2, cs2, &n2);
    int e2[] = {0, 0};
    CHECK_EQ_INT(n2, 2);
    CHECK_INT_ARRAY(d2, e2, 2);

    puts("3898. Find the Degree of Each Vertex: OK");
    return 0;
}