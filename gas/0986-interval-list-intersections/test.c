#include "test_util.h"

int **intervalIntersection(int **firstList, int firstListSize, int *firstListColSize,
                           int **secondList, int secondListSize, int *secondListColSize,
                           int *returnSize, int **returnColumnSizes);

int main(void)
{
    int a0[2] = {0, 2}, a1[2] = {5, 10}, a2[2] = {13, 23}, a3[2] = {24, 25};
    int *f[4] = {a0, a1, a2, a3};
    int b0[2] = {1, 5}, b1[2] = {8, 12}, b2[2] = {15, 24}, b3[2] = {25, 26};
    int *s[4] = {b0, b1, b2, b3};
    int fc[4] = {2, 2, 2, 2}, sc[4] = {2, 2, 2, 2};
    int n = 0;
    int *cols = NULL;
    int **r = intervalIntersection(f, 4, fc, s, 4, sc, &n, &cols);
    CHECK_EQ_INT(n, 6);
    int exp[6][2] = {{1, 2}, {5, 5}, {8, 10}, {15, 23}, {24, 24}, {25, 25}};
    for (int i = 0; i < 6; ++i) {
        CHECK_EQ_INT(cols[i], 2);
        CHECK_EQ_INT(r[i][0], exp[i][0]);
        CHECK_EQ_INT(r[i][1], exp[i][1]);
    }

    int n2 = 0;
    int *cols2 = NULL;
    int **r2 = intervalIntersection(f, 4, fc, NULL, 0, NULL, &n2, &cols2);
    CHECK_EQ_INT(n2, 0);
    CHECK(r2 != NULL);
    puts("986. Interval List Intersections: OK");
    return 0;
}