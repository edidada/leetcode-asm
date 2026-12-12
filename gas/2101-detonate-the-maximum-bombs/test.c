#include "test_util.h"

int maximumDetonation(int **bombs, int bombsSize, int *bombsColSize);

int main(void)
{
    int b1[2][3] = {{2, 1, 3}, {6, 1, 4}};
    int *p1[2] = {b1[0], b1[1]};
    int c1 = 3;
    CHECK_EQ_INT(maximumDetonation(p1, 2, &c1), 2);

    int b2[2][3] = {{1, 1, 5}, {10, 10, 5}};
    int *p2[2] = {b2[0], b2[1]};
    int c2 = 3;
    CHECK_EQ_INT(maximumDetonation(p2, 2, &c2), 1);

    int b3[5][3] = {{1, 2, 3}, {2, 3, 1}, {3, 4, 2}, {4, 5, 3}, {5, 6, 4}};
    int *p3[5] = {b3[0], b3[1], b3[2], b3[3], b3[4]};
    int c3 = 3;
    CHECK_EQ_INT(maximumDetonation(p3, 5, &c3), 5);

    int b4[1][3] = {{0, 0, 1}};
    int *p4[1] = {b4[0]};
    int c4 = 3;
    CHECK_EQ_INT(maximumDetonation(p4, 1, &c4), 1);

    puts("2101. Detonate the Maximum Bombs: OK");
    return 0;
}
