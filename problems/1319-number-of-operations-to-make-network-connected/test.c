#include "test_util.h"

int makeConnected(int n, int **connections, int connectionsSize, int *connectionsColSize);

int main(void)
{
    int a[4][2] = {{0, 1}, {0, 2}, {1, 2}};
    int *ra[4] = {a[0], a[1], a[2], a[3]};
    int c1 = 2;
    CHECK_EQ_INT(makeConnected(4, ra, 3, &c1), 1);

    int b[4][2] = {{0, 1}, {0, 2}, {1, 2}, {3, 4}};
    int *rb[4] = {b[0], b[1], b[2], b[3]};
    int c2 = 2;
    CHECK_EQ_INT(makeConnected(6, rb, 4, &c2), -1);

    int d[5][2] = {{0, 1}, {0, 2}, {1, 2}, {3, 4}, {3, 5}};
    int *rd[5] = {d[0], d[1], d[2], d[3], d[4]};
    int c3 = 2;
    CHECK_EQ_INT(makeConnected(6, rd, 5, &c3), 1);

    int e[2][2] = {{0, 1}, {0, 2}};
    int *re[2] = {e[0], e[1]};
    int c4 = 2;
    CHECK_EQ_INT(makeConnected(5, re, 2, &c4), -1);
    puts("1319. Number of Operations to Make Network Connected: OK");
    return 0;
}