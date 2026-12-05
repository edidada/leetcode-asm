#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool checkValid(int **matrix, int matrixSize, int *matrixColSize);

static void check_case(int **matrix, int n, int expected)
{
    int col_size[128];
    for (int i = 0; i < n; ++i)
        col_size[i] = n;
    CHECK_EQ_INT(checkValid(matrix, n, col_size), expected);
}

int main(void)
{
    int a1[] = {1, 2, 3};
    int a2[] = {3, 1, 2};
    int a3[] = {2, 3, 1};
    int *m1[] = {a1, a2, a3};
    check_case(m1, 3, 1);

    int b1[] = {1, 1, 1};
    int b2[] = {1, 2, 3};
    int b3[] = {1, 2, 3};
    int *m2[] = {b1, b2, b3};
    check_case(m2, 3, 0);

    int c1[] = {1, 2};
    int c2[] = {2, 2};
    int *m3[] = {c1, c2};
    check_case(m3, 2, 0);

    int d1[] = {1};
    int *m4[] = {d1};
    check_case(m4, 1, 1);

    int e1[] = {2};
    int *m5[] = {e1};
    check_case(m5, 1, 0);

    int f1[] = {1, 2, 3, 4};
    int f2[] = {2, 3, 4, 1};
    int f3[] = {3, 4, 1, 2};
    int f4[] = {4, 1, 2, 3};
    int *m6[] = {f1, f2, f3, f4};
    check_case(m6, 4, 1);

    int g1[] = {1, 2, 3};
    int g2[] = {2, 3, 1};
    int g3[] = {3, 1, 2};
    int *m7[] = {g1, g2, g3};
    CHECK_EQ_INT(checkValid(m7, 3, NULL), 1);

    puts("2133. Check if Every Row and Column Contains All Numbers: OK");
    return 0;
}
