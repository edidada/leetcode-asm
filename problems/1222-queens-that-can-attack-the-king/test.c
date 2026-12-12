#include "test_util.h"

int **queensAttacktheKing(int **queens, int queensSize, int *queensColSize, int *king,
                         int kingSize, int *returnSize, int **returnColumnSizes);

static int has(int **res, int n, int a, int b)
{
    for (int i = 0; i < n; i++)
        if (res[i][0] == a && res[i][1] == b) return 1;
    return 0;
}

int main(void)
{
    int q0[2] = {0, 1}, q1[2] = {1, 0}, q2[2] = {4, 0}, q3[2] = {0, 4}, q4[2] = {3, 3};
    int q5[2] = {2, 4};
    int *queens[6] = {q0, q1, q2, q3, q4, q5};
    int qc[6] = {2, 2, 2, 2, 2, 2};
    int king[2] = {0, 0};
    int n = 0;
    int *cols = 0;
    int **r = queensAttacktheKing(queens, 6, qc, king, 2, &n, &cols);
    CHECK_EQ_INT(n, 3);
    CHECK(has(r, n, 0, 1));
    CHECK(has(r, n, 1, 0));
    CHECK(has(r, n, 3, 3));

    int p0[2] = {0, 0}, p1[2] = {1, 1}, p2[2] = {2, 2}, p3[2] = {3, 4};
    int p4[2] = {3, 5}, p5[2] = {4, 4}, p6[2] = {4, 5};
    int *queens2[7] = {p0, p1, p2, p3, p4, p5, p6};
    int qc2[7] = {2, 2, 2, 2, 2, 2, 2};
    int king2[2] = {3, 3};
    int n2 = 0;
    int *cols2 = 0;
    int **r2 = queensAttacktheKing(queens2, 7, qc2, king2, 2, &n2, &cols2);
    CHECK_EQ_INT(n2, 3);
    CHECK(has(r2, n2, 2, 2));
    CHECK(has(r2, n2, 3, 4));
    CHECK(has(r2, n2, 4, 4));
    puts("1222. Queens That Can Attack the King: OK");
    return 0;
}