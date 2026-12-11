#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *findMissingAndRepeatedValues(int **grid, int gridSize, int *gridColSize,
                                  int *returnSize);

static void check_case(int **grid, int n, int repeated, int missing)
{
    int return_size = -1;
    int cols[64];
    for (int i = 0; i < n; ++i)
        cols[i] = n;
    int *result = findMissingAndRepeatedValues(grid, n, cols, &return_size);
    CHECK_EQ_INT(return_size, 2);
    CHECK(result != NULL);
    CHECK_EQ_INT(result[0], repeated);
    CHECK_EQ_INT(result[1], missing);
}

int main(void)
{
    int a1[] = {1, 3};
    int a2[] = {2, 2};
    int *g1[] = {a1, a2};
    check_case(g1, 2, 2, 4);

    int b1[] = {9, 1, 7};
    int b2[] = {8, 9, 2};
    int b3[] = {3, 4, 6};
    int *g2[] = {b1, b2, b3};
    check_case(g2, 3, 9, 5);

    int c1[] = {1, 2, 3, 4};
    int c2[] = {5, 6, 7, 8};
    int c3[] = {9, 10, 11, 12};
    int c4[] = {13, 14, 15, 13};
    int *g3[] = {c1, c2, c3, c4};
    check_case(g3, 4, 13, 16);

    puts("2965. Find Missing and Repeated Values: OK");
    return 0;
}
