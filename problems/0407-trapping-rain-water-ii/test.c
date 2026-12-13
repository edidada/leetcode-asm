#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    int r1[3][6] = {
        {1, 4, 3, 1, 3, 2},
        {3, 2, 1, 3, 2, 4},
        {2, 3, 3, 2, 3, 1}
    };
    int cols1[3] = {6, 6, 6};
    int *h1[3] = {r1[0], r1[1], r1[2]};
    CHECK_EQ_INT(trapRainWater(h1, 3, cols1), 4);

    int r2[3][6] = {
        {3, 3, 3, 3, 3, 3},
        {3, 2, 2, 2, 2, 3},
        {3, 3, 3, 3, 3, 3}
    };
    int *h2[3] = {r2[0], r2[1], r2[2]};
    CHECK_EQ_INT(trapRainWater(h2, 3, cols1), 4);

    int r3[1][2] = {{1, 2}};
    int cols3[1] = {2};
    int *h3[1] = {r3[0]};
    CHECK_EQ_INT(trapRainWater(h3, 1, cols3), 0);
    puts("407. Trapping Rain Water II: OK");
    return 0;
}