#include "test_util.h"

int kthLargestValue(int **matrix, int matrixSize, int *matrixColSize, int k);

int main(void)
{
    int r[2][2] = {{5, 2}, {1, 6}};
    int *m[2] = {r[0], r[1]};
    int col = 2;
    CHECK_EQ_INT(kthLargestValue(m, 2, &col, 1), 7);
    CHECK_EQ_INT(kthLargestValue(m, 2, &col, 2), 5);
    CHECK_EQ_INT(kthLargestValue(m, 2, &col, 3), 4);
    CHECK_EQ_INT(kthLargestValue(m, 2, &col, 4), 0);
    puts("1738. Find Kth Largest XOR Coordinate Value: OK");
    return 0;
}
