#include <stdbool.h>
#include "test_util.h"

int **kClosest(int **points, int pointsSize, int *pointsColSize, int k,
               int *returnSize, int **returnColumnSizes);

int main(void)
{
    int p0[] = {1, 3}, p1[] = {-2, 2};
    int *a[] = {p0, p1};
    int ca[2] = {2, 2};
    int rs = 0, *cols = 0;
    int **r = kClosest(a, 2, ca, 1, &rs, &cols);
    CHECK_EQ_INT(rs, 1);
    CHECK_EQ_INT(r[0][0], -2);
    CHECK_EQ_INT(r[0][1], 2);

    int q0[] = {3, 3}, q1[] = {5, -1}, q2[] = {-2, 4};
    int *b[] = {q0, q1, q2};
    int cb[3] = {2, 2, 2};
    int rs2 = 0, *cols2 = 0;
    int **r2 = kClosest(b, 3, cb, 2, &rs2, &cols2);
    CHECK_EQ_INT(rs2, 2);
    /* 选出的两点距离平方应为 18 与 20 */
    int d0 = r2[0][0] * r2[0][0] + r2[0][1] * r2[0][1];
    int d1 = r2[1][0] * r2[1][0] + r2[1][1] * r2[1][1];
    int lo = d0 < d1 ? d0 : d1;
    int hi = d0 < d1 ? d1 : d0;
    CHECK_EQ_INT(lo, 18);
    CHECK_EQ_INT(hi, 20);

    puts("973. K Closest Points to Origin: OK");
    return 0;
}