#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool checkXMatrix(int **grid, int gridSize, int *gridColSize);

static void check_case(int **grid, int n, int expected)
{
    int col_size[64];
    for (int i = 0; i < n; ++i)
        col_size[i] = n;
    CHECK_EQ_INT(checkXMatrix(grid, n, col_size), expected);
}

int main(void)
{
    int a1[] = {2, 0, 0, 1};
    int a2[] = {0, 3, 1, 0};
    int a3[] = {0, 5, 2, 0};
    int a4[] = {4, 0, 0, 2};
    int *m1[] = {a1, a2, a3, a4};
    check_case(m1, 4, 1);

    int b1[] = {5, 7, 0};
    int b2[] = {0, 3, 0};
    int b3[] = {0, 5, 2};
    int *m2[] = {b1, b2, b3};
    check_case(m2, 3, 0);

    int c1[] = {1};
    int *m3[] = {c1};
    check_case(m3, 1, 1);

    int d1[] = {0};
    int *m4[] = {d1};
    check_case(m4, 1, 0);

    int e1[] = {1, 1};
    int e2[] = {1, 1};
    int *m5[] = {e1, e2};
    check_case(m5, 2, 1);

    int f1[] = {1, 2};
    int f2[] = {2, 0};
    int *m6[] = {f1, f2};
    check_case(m6, 2, 0);

    puts("2319. Check if Matrix Is an X-Matrix: OK");
    return 0;
}
