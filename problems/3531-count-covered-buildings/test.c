#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countCoveredBuildings(int n, int **buildings, int buildingsSize,
                          int *buildingsColSize);

int main(void)
{
    int b0[] = {0, 0};
    int b1[] = {0, 1};
    int b2[] = {1, 0};
    int b3[] = {1, 1};
    int *g1[] = {b0, b1, b2, b3};
    int c1[] = {2, 2, 2, 2};
    CHECK_EQ_INT(countCoveredBuildings(2, g1, 4, c1), 0);

    int *g2[9];
    int d0[] = {0, 0}, d1[] = {0, 1}, d2[] = {0, 2};
    int d3[] = {1, 0}, d4[] = {1, 1}, d5[] = {1, 2};
    int d6[] = {2, 0}, d7[] = {2, 1}, d8[] = {2, 2};
    g2[0] = d0; g2[1] = d1; g2[2] = d2;
    g2[3] = d3; g2[4] = d4; g2[5] = d5;
    g2[6] = d6; g2[7] = d7; g2[8] = d8;
    int c2[] = {2, 2, 2, 2, 2, 2, 2, 2, 2};
    CHECK_EQ_INT(countCoveredBuildings(3, g2, 9, c2), 1);

    int *g3[16];
    int e[16][2];
    int c3[16];
    for (int i = 0; i < 16; ++i) {
        e[i][0] = i / 4;
        e[i][1] = i % 4;
        g3[i] = e[i];
        c3[i] = 2;
    }
    CHECK_EQ_INT(countCoveredBuildings(4, g3, 16, c3), 4);

    int f0[] = {0, 0};
    int f1[] = {0, 2};
    int f2[] = {2, 0};
    int f3[] = {2, 2};
    int f4[] = {1, 1};
    int *g4[] = {f0, f1, f2, f3, f4};
    int c4[] = {2, 2, 2, 2, 2};
    CHECK_EQ_INT(countCoveredBuildings(3, g4, 5, c4), 0);

    puts("3531. Count Covered Buildings: OK");
    return 0;
}
