#include <stdbool.h>
#include "test_util.h"

int **sortTheStudents(int **score, int scoreSize, int *scoreColSize, int k,
                      int *returnSize, int **returnColumnSizes);

int main(void)
{
    int a0[4] = {10, 6, 9, 1};
    int a1[4] = {7, 5, 11, 2};
    int a2[4] = {4, 8, 3, 15};
    int *sc[3] = {a0, a1, a2};
    int cs[3] = {4, 4, 4};
    int rs = 0;
    int *rcs = 0;
    int **out = sortTheStudents(sc, 3, cs, 2, &rs, &rcs);
    CHECK_EQ_INT(rs, 3);
    CHECK_EQ_INT(rcs[0], 4);
    CHECK_EQ_INT(out[0][2], 11);
    CHECK_EQ_INT(out[1][2], 9);
    CHECK_EQ_INT(out[2][2], 3);

    int b0[2] = {3, 1};
    int b1[2] = {1, 2};
    int *sc2[2] = {b0, b1};
    int cs2[2] = {2, 2};
    int rs2 = 0;
    int *rcs2 = 0;
    int **out2 = sortTheStudents(sc2, 2, cs2, 0, &rs2, &rcs2);
    CHECK_EQ_INT(out2[0][0], 3);
    CHECK_EQ_INT(out2[1][0], 1);

    puts("2545. Sort the Students by Their Kth Score: OK");
    return 0;
}