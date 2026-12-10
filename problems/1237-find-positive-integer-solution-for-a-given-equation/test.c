#include "test_util.h"

int **findSolution(int (*customfunction)(int, int), int z, int *returnSize,
                   int ***returnColumnSizes);

static int f_add(int x, int y) { return x + y; }
static int f_mul(int x, int y) { return x * y; }

int main(void)
{
    int n = 0;
    int *rcs = NULL;
    int **r = findSolution(f_add, 5, &n, (int ***)&rcs);
    CHECK_EQ_INT(n, 4);
    for (int i = 0; i < n; i++) {
        CHECK_EQ_INT(rcs[i], 2);
        CHECK_EQ_INT(r[i][0] + r[i][1], 5);
    }

    int n2 = 0;
    int *rcs2 = NULL;
    int **r2 = findSolution(f_mul, 6, &n2, (int ***)&rcs2);
    CHECK_EQ_INT(n2, 4);
    for (int i = 0; i < n2; i++) {
        CHECK_EQ_INT(rcs2[i], 2);
        CHECK_EQ_INT(r2[i][0] * r2[i][1], 6);
    }

    int n3 = 0;
    int *rcs3 = NULL;
    int **r3 = findSolution(f_add, 2, &n3, (int ***)&rcs3);
    CHECK_EQ_INT(n3, 1);
    CHECK_EQ_INT(r3[0][0], 1);
    CHECK_EQ_INT(r3[0][1], 1);
    puts("1237. Find Positive Integer Solution for a Given Equation: OK");
    return 0;
}