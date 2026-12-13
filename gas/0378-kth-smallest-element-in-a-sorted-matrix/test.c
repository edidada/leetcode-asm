#include "test_util.h"

int kthSmallest(int **matrix, int matrixSize, int *matrixColSize, int k);

int main(void)
{
    {
        int r0[] = {1, 5, 9};
        int r1[] = {10, 11, 13};
        int r2[] = {12, 13, 15};
        int *m[] = {r0, r1, r2};
        int cs = 3;
        CHECK_EQ_INT(kthSmallest(m, 3, &cs, 8), 13);
    }
    {
        int r0[] = {-5};
        int *m[] = {r0};
        int cs = 1;
        CHECK_EQ_INT(kthSmallest(m, 1, &cs, 1), -5);
    }
    {
        int r0[] = {1, 2};
        int r1[] = {1, 3};
        int *m[] = {r0, r1};
        int cs = 2;
        CHECK_EQ_INT(kthSmallest(m, 2, &cs, 2), 1);
    }
    puts("378. Kth Smallest Element in a Sorted Matrix: OK");
    return 0;
}