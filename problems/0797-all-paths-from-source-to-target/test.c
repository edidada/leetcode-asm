#include <stdbool.h>
#include "test_util.h"

int **allPathsSourceTarget(int **graph, int graphSize, int *graphColSize,
                           int *returnSize, int **returnColumnSizes);

int main(void)
{
    int r0[2] = {1, 2}, r1[1] = {3}, r2[1] = {3}, r3[1] = {0};
    int *g1[4] = {r0, r1, r2, r3};
    int cs1[4] = {2, 1, 1, 0};
    int n = 0;
    int *cols = NULL;
    int **res = allPathsSourceTarget(g1, 4, cs1, &n, &cols);
    CHECK_EQ_INT(n, 2);
    int found0 = 0, found1 = 0;
    for (int i = 0; i < n; i++) {
        CHECK_EQ_INT(cols[i], 3);
        if (res[i][0] == 0 && res[i][1] == 1 && res[i][2] == 3) found0 = 1;
        if (res[i][0] == 0 && res[i][1] == 2 && res[i][2] == 3) found1 = 1;
    }
    CHECK_EQ_INT(found0, 1);
    CHECK_EQ_INT(found1, 1);

    int s0[3] = {1, 2, 3}, s1[1] = {2}, s2[1] = {3}, s3[1] = {0};
    int *g2[4] = {s0, s1, s2, s3};
    int cs2[4] = {3, 1, 1, 0};
    int m = 0;
    int *cols2 = NULL;
    int **res2 = allPathsSourceTarget(g2, 4, cs2, &m, &cols2);
    CHECK_EQ_INT(m, 3);
    (void)res2;
    puts("797. All Paths From Source to Target: OK");
    return 0;
}