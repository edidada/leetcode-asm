#include "test_util.h"

int maxSideLength(int **mat, int matSize, int *matColSize, int threshold);

int main(void)
{
    int a[5][5] = {
        {1, 1, 3, 2, 4}, {1, 1, 3, 2, 4}, {1, 1, 3, 2, 4}, {1, 1, 3, 2, 4}, {1, 1, 3, 2, 4}};
    int *ra[5] = {a[0], a[1], a[2], a[3], a[4]};
    int c1 = 5;
    CHECK_EQ_INT(maxSideLength(ra, 5, &c1, 4), 2);

    int b[4][4] = {{2, 2, 2, 2}, {2, 2, 2, 2}, {2, 2, 2, 2}, {2, 2, 2, 2}};
    int *rb[4] = {b[0], b[1], b[2], b[3]};
    int c2 = 4;
    CHECK_EQ_INT(maxSideLength(rb, 4, &c2, 1), 0);

    int d[3][3] = {{2, 2, 2}, {2, 2, 2}, {2, 2, 2}};
    int *rd[3] = {d[0], d[1], d[2]};
    int c3 = 3;
    CHECK_EQ_INT(maxSideLength(rd, 3, &c3, 12), 2);

    int e[2][2] = {{1, 1}, {1, 1}};
    int *re[2] = {e[0], e[1]};
    int c4 = 2;
    CHECK_EQ_INT(maxSideLength(re, 2, &c4, 4), 2);
    puts("1292. Maximum Side Length of a Square with Sum <= Threshold: OK");
    return 0;
}