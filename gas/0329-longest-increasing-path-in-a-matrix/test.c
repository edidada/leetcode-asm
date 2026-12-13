#include "test_util.h"

int longestIncreasingPath(int **matrix, int matrixSize, int *matrixColSize);

int main(void)
{
    {
        int r0[] = {9, 9, 4};
        int r1[] = {6, 6, 8};
        int r2[] = {2, 1, 1};
        int *m[] = {r0, r1, r2};
        int c[] = {3, 3, 3};
        CHECK_EQ_INT(longestIncreasingPath(m, 3, c), 4);
    }
    {
        int r0[] = {3, 4, 5};
        int r1[] = {3, 2, 6};
        int r2[] = {2, 2, 1};
        int *m[] = {r0, r1, r2};
        int c[] = {3, 3, 3};
        CHECK_EQ_INT(longestIncreasingPath(m, 3, c), 4);
    }
    {
        int r0[] = {1};
        int *m[] = {r0};
        int c[] = {1};
        CHECK_EQ_INT(longestIncreasingPath(m, 1, c), 1);
    }

    puts("329. Longest Increasing Path in a Matrix: OK");
    return 0;
}