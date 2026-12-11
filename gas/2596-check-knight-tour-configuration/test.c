#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool checkValidGrid(int **grid, int gridSize, int *gridColSize);

int main(void)
{
    int r1[] = {0, 11, 16, 5, 20};
    int r2[] = {17, 4, 19, 10, 15};
    int r3[] = {12, 1, 8, 21, 6};
    int r4[] = {3, 18, 23, 14, 9};
    int r5[] = {24, 13, 2, 7, 22};
    int *g1[] = {r1, r2, r3, r4, r5};
    int c1[] = {5, 5, 5, 5, 5};
    CHECK(checkValidGrid(g1, 5, c1));

    int a1[] = {0, 1, 2};
    int a2[] = {3, 4, 5};
    int a3[] = {6, 7, 8};
    int *g2[] = {a1, a2, a3};
    int c2[] = {3, 3, 3};
    CHECK(!checkValidGrid(g2, 3, c2));

    int one[] = {0};
    int *g3[] = {one};
    int c3[] = {1};
    CHECK(checkValidGrid(g3, 1, c3));

    puts("2596. Check Knight Tour Configuration: OK");
    return 0;
}
