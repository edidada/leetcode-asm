#include "test_util.h"

int **updateMatrix(int **mat, int matSize, int *matColSize, int *returnSize, int **returnColumnSizes);

int main(void)
{
    {
        int r0[] = {0, 0, 0};
        int r1[] = {0, 1, 0};
        int r2[] = {0, 0, 0};
        int *m[] = {r0, r1, r2};
        int c[] = {3, 3, 3};
        int n = 0;
        int *cols = NULL;
        int **r = updateMatrix(m, 3, c, &n, &cols);
        CHECK_EQ_INT(n, 3);
        int e0[] = {0, 0, 0}; CHECK_INT_ARRAY(r[0], e0, 3);
        int e1[] = {0, 1, 0}; CHECK_INT_ARRAY(r[1], e1, 3);
        int e2[] = {0, 0, 0}; CHECK_INT_ARRAY(r[2], e2, 3);
        free(cols);
        free(r[0]);
        free(r);
    }
    {
        int r0[] = {0, 0, 0};
        int r1[] = {0, 1, 0};
        int r2[] = {1, 1, 1};
        int *m[] = {r0, r1, r2};
        int c[] = {3, 3, 3};
        int n = 0;
        int *cols = NULL;
        int **r = updateMatrix(m, 3, c, &n, &cols);
        CHECK_EQ_INT(n, 3);
        int e0[] = {0, 0, 0}; CHECK_INT_ARRAY(r[0], e0, 3);
        int e1[] = {0, 1, 0}; CHECK_INT_ARRAY(r[1], e1, 3);
        int e3[] = {1, 2, 1}; CHECK_INT_ARRAY(r[2], e3, 3);
        free(cols);
        free(r[0]);
        free(r);
    }

    puts("542. 01 Matrix: OK");
    return 0;
}