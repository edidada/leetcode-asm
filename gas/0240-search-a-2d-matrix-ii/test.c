#include "test_util.h"

int searchMatrix2(int **matrix, int rows, int cols, int target);

int main(void)
{
    int r0[] = {1, 4, 7, 11, 15};
    int r1[] = {2, 5, 8, 12, 19};
    int r2[] = {3, 6, 9, 16, 22};
    int r3[] = {10, 13, 14, 17, 24};
    int r4[] = {18, 21, 23, 26, 30};
    int *m[] = {r0, r1, r2, r3, r4};
    CHECK_EQ_INT(searchMatrix2(m, 5, 5, 5), 1);
    CHECK_EQ_INT(searchMatrix2(m, 5, 5, 20), 0);
    CHECK_EQ_INT(searchMatrix2(m, 5, 5, 30), 1);
    CHECK_EQ_INT(searchMatrix2(m, 5, 5, 1), 1);

    puts("240. Search a 2D Matrix II: OK");
    return 0;
}
