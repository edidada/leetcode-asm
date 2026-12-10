#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int oddCells(int m, int n, int **indices, int indicesSize, int *indicesColSize);

static int run_case(int m, int n, int idx[][2], int count)
{
    int *ptrs[16];
    int cols[16];
    for (int i = 0; i < count; ++i) {
        ptrs[i] = idx[i];
        cols[i] = 2;
    }
    return oddCells(m, n, ptrs, count, cols);
}

int main(void)
{
    int i1[][2] = {{0, 1}, {1, 1}};
    CHECK_EQ_INT(run_case(2, 3, i1, 2), 6);

    int i2[][2] = {{1, 1}, {0, 0}};
    CHECK_EQ_INT(run_case(2, 2, i2, 2), 0);

    int i3[][2] = {{0, 0}};
    CHECK_EQ_INT(run_case(1, 2, i3, 1), 1);

    CHECK_EQ_INT(run_case(3, 3, NULL, 0), 0);

    int i5[][2] = {{0, 0}};
    CHECK_EQ_INT(run_case(2, 3, i5, 1), 3);

    int i6[][2] = {{0, 0}, {0, 0}};
    CHECK_EQ_INT(run_case(1, 1, i6, 2), 0);

    int i7[][2] = {{0, 0}, {0, 1}, {0, 2}};
    CHECK_EQ_INT(run_case(2, 3, i7, 3), 3);

    puts("1252. Cells with Odd Values in a Matrix: OK");
    return 0;
}
