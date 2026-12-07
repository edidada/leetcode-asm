#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maximumRows(int **matrix, int matrixSize, int *matrixColSize, int numSelect);

int main(void)
{
    int a0[] = {0, 0, 0};
    int a1[] = {1, 0, 1};
    int a2[] = {0, 1, 1};
    int a3[] = {0, 0, 1};
    int *m1[] = {a0, a1, a2, a3};
    int c1[] = {3, 3, 3, 3};
    CHECK_EQ_INT(maximumRows(m1, 4, c1, 2), 3);

    int b0[] = {1};
    int b1[] = {0};
    int *m2[] = {b0, b1};
    int c2[] = {1, 1};
    CHECK_EQ_INT(maximumRows(m2, 2, c2, 1), 2);

    int d0[] = {1, 0};
    int d1[] = {0, 1};
    int *m3[] = {d0, d1};
    int c3[] = {2, 2};
    CHECK_EQ_INT(maximumRows(m3, 2, c3, 1), 1);

    int e0[] = {0, 0};
    int e1[] = {0, 0};
    int *m4[] = {e0, e1};
    int c4[] = {2, 2};
    CHECK_EQ_INT(maximumRows(m4, 2, c4, 1), 2);

    puts("2397. Maximum Rows Covered by Columns: OK");
    return 0;
}
