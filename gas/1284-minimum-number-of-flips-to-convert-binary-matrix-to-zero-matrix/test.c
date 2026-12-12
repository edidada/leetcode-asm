#include "test_util.h"

int minFlips(int **mat, int matSize, int *matColSize);

int main(void)
{
    int a[3][3] = {{0, 0}, {0, 1}};
    int *ra[2] = {a[0], a[1]};
    int c1 = 2;
    CHECK_EQ_INT(minFlips(ra, 2, &c1), 3);

    int b[1][1] = {{0}};
    int *rb[1] = {b[0]};
    int c2 = 1;
    CHECK_EQ_INT(minFlips(rb, 1, &c2), 0);

    int d[3][3] = {{1, 1, 1}, {1, 0, 1}, {0, 0, 0}};
    int *rd[3] = {d[0], d[1], d[2]};
    int c3 = 3;
    CHECK_EQ_INT(minFlips(rd, 3, &c3), 6);

    int e[3][3] = {{1, 0, 0}, {1, 0, 0}};
    int *re[2] = {e[0], e[1]};
    int c4 = 3;
    CHECK_EQ_INT(minFlips(re, 2, &c4), -1);
    puts("1284. Minimum Number of Flips to Convert Binary Matrix to Zero Matrix: OK");
    return 0;
}