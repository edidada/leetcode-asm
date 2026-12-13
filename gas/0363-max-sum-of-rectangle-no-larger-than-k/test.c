#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    int r1[2][2] = {{1, 0}, {0, 1}};
    int *m1[2] = {r1[0], r1[1]};
    int c1[2] = {2, 2};
    CHECK_EQ_INT(maxSumSubmatrix(m1, 2, c1, 0), 0);

    int r2[1][3] = {{2, 2, -1}};
    int *m2[1] = {r2[0]};
    int c2[1] = {3};
    CHECK_EQ_INT(maxSumSubmatrix(m2, 1, c2, 3), 3);

    int r3[3][3] = {{2, 2, -1}, {0, 0, 2}, {0, 0, 1}};
    int *m3[3] = {r3[0], r3[1], r3[2]};
    int c3[3] = {3, 3, 3};
    CHECK_EQ_INT(maxSumSubmatrix(m3, 3, c3, 3), 3);

    int r4[1][1] = {{5}};
    int *m4[1] = {r4[0]};
    int c4[1] = {1};
    CHECK_EQ_INT(maxSumSubmatrix(m4, 1, c4, 5), 5);
    puts("363. Max Sum of Rectangle No Larger Than K: OK");
    return 0;
}