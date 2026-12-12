#include "test_util.h"

int minimumEffortPath(int **heights, int heightsSize, int *heightsColSize);

int main(void)
{
    int r1[3][3] = {{1, 2, 2}, {3, 8, 2}, {5, 3, 5}};
    int *h1[3] = {r1[0], r1[1], r1[2]};
    int c1 = 3;
    CHECK_EQ_INT(minimumEffortPath(h1, 3, &c1), 2);

    int r2[3][3] = {{1, 2, 3}, {3, 8, 4}, {5, 3, 5}};
    int *h2[3] = {r2[0], r2[1], r2[2]};
    int c2 = 3;
    CHECK_EQ_INT(minimumEffortPath(h2, 3, &c2), 1);

    int r3[4][5] = {{1, 2, 1, 1, 1}, {1, 2, 1, 2, 1}, {1, 2, 1, 2, 1}, {1, 1, 1, 2, 1}};
    int *h3[4] = {r3[0], r3[1], r3[2], r3[3]};
    int c3 = 5;
    CHECK_EQ_INT(minimumEffortPath(h3, 4, &c3), 0);

    int r4[1][1] = {{5}};
    int *h4[1] = {r4[0]};
    int c4 = 1;
    CHECK_EQ_INT(minimumEffortPath(h4, 1, &c4), 0);

    puts("1631. Path With Minimum Effort: OK");
    return 0;
}
