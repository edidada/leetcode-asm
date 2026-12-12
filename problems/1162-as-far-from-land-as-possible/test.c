#include "test_util.h"

int maxDistance(int **grid, int n, int *colSize);

int main(void)
{
    int r1a[3] = {1, 0, 1};
    int r1b[3] = {0, 0, 0};
    int r1c[3] = {1, 0, 1};
    int *g1[3] = {r1a, r1b, r1c};
    int cs1[3] = {3, 3, 3};
    CHECK_EQ_INT(maxDistance(g1, 3, cs1), 2);

    int r2a[3] = {1, 0, 0};
    int r2b[3] = {0, 0, 0};
    int r2c[3] = {0, 0, 0};
    int *g2[3] = {r2a, r2b, r2c};
    int cs2[3] = {3, 3, 3};
    CHECK_EQ_INT(maxDistance(g2, 3, cs2), 4);

    int r3a[2] = {1, 1};
    int r3b[2] = {1, 1};
    int *g3[2] = {r3a, r3b};
    int cs3[2] = {2, 2};
    CHECK_EQ_INT(maxDistance(g3, 2, cs3), -1);

    int r4a[2] = {0, 0};
    int r4b[2] = {0, 0};
    int *g4[2] = {r4a, r4b};
    int cs4[2] = {2, 2};
    CHECK_EQ_INT(maxDistance(g4, 2, cs4), -1);
    puts("1162. As Far From Land as Possible: OK");
    return 0;
}