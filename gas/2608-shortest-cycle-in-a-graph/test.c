#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int findShortestCycle(int n, int **edges, int edgesSize, int *edgesColSize);

int main(void)
{
    int t0[] = {0, 1};
    int t1[] = {1, 2};
    int t2[] = {2, 0};
    int *triangle[] = {t0, t1, t2};
    int cols[] = {2, 2, 2};
    CHECK_EQ_INT(findShortestCycle(3, triangle, 3, cols), 3);

    int d0[] = {0, 1};
    int d1[] = {0, 2};
    int *tree[] = {d0, d1};
    int cols2[] = {2, 2};
    CHECK_EQ_INT(findShortestCycle(4, tree, 2, cols2), -1);

    int s0[] = {0, 1};
    int s1[] = {1, 2};
    int s2[] = {2, 3};
    int s3[] = {3, 0};
    int *square[] = {s0, s1, s2, s3};
    int cols4[] = {2, 2, 2, 2};
    CHECK_EQ_INT(findShortestCycle(4, square, 4, cols4), 4);

    int g0[] = {0, 1};
    int g1[] = {1, 2};
    int g2[] = {2, 3};
    int g3[] = {3, 0};
    int g4[] = {0, 2};
    int *with_diag[] = {g0, g1, g2, g3, g4};
    int cols5[] = {2, 2, 2, 2, 2};
    CHECK_EQ_INT(findShortestCycle(4, with_diag, 5, cols5), 3);

    CHECK_EQ_INT(findShortestCycle(1, NULL, 0, NULL), -1);

    puts("2608. Shortest Cycle in a Graph: OK");
    return 0;
}
