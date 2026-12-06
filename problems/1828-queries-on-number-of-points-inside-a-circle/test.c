#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *countPoints(int **points, int pointsSize, int *pointsColSize,
                 int **queries, int queriesSize, int *queriesColSize,
                 int *returnSize);

int main(void)
{
    int p1[] = {1, 3};
    int p2[] = {3, 3};
    int p3[] = {5, 3};
    int p4[] = {2, 2};
    int *points1[] = {p1, p2, p3, p4};
    int q1[] = {2, 3, 1};
    int q2[] = {4, 3, 1};
    int q3[] = {1, 1, 2};
    int *queries1[] = {q1, q2, q3};
    int pc1[] = {2, 2, 2, 2};
    int qc1[] = {3, 3, 3};
    int e1[] = {3, 2, 2};
    int rs1 = -1;
    int *r1 = countPoints(points1, 4, pc1, queries1, 3, qc1, &rs1);
    CHECK_EQ_INT(rs1, 3);
    CHECK_INT_ARRAY(r1, e1, 3);

    int s1[] = {1, 1};
    int s2[] = {2, 2};
    int s3[] = {3, 3};
    int s4[] = {4, 4};
    int s5[] = {5, 5};
    int *points2[] = {s1, s2, s3, s4, s5};
    int t1[] = {1, 2, 2};
    int t2[] = {2, 2, 2};
    int t3[] = {4, 3, 2};
    int t4[] = {4, 3, 3};
    int *queries2[] = {t1, t2, t3, t4};
    int pc2[] = {2, 2, 2, 2, 2};
    int qc2[] = {3, 3, 3, 3};
    int e2[] = {2, 3, 2, 4};
    int rs2 = -1;
    int *r2 = countPoints(points2, 5, pc2, queries2, 4, qc2, &rs2);
    CHECK_EQ_INT(rs2, 4);
    CHECK_INT_ARRAY(r2, e2, 4);

    puts("1828. Queries on Number of Points Inside a Circle: OK");
    return 0;
}
