#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int *zigzagTraversal(int **grid, int gridSize, int *gridColSize,
                     int *returnSize);

int main(void)
{
    int g1_0[] = {1, 2};
    int g1_1[] = {3, 4};
    int *g1[] = {g1_0, g1_1};
    int cs1[] = {2, 2};
    int n1 = -1;
    int *r1 = zigzagTraversal(g1, 2, cs1, &n1);
    CHECK_EQ_INT(n1, 2);
    int e1[] = {1, 4};
    CHECK_INT_ARRAY(r1, e1, 2);

    int g2_0[] = {1, 2, 3};
    int g2_1[] = {4, 5, 6};
    int g2_2[] = {7, 8, 9};
    int *g2[] = {g2_0, g2_1, g2_2};
    int cs2[] = {3, 3, 3};
    int n2 = -1;
    int *r2 = zigzagTraversal(g2, 3, cs2, &n2);
    CHECK_EQ_INT(n2, 5);
    int e2[] = {1, 3, 5, 7, 9};
    CHECK_INT_ARRAY(r2, e2, 5);

    int g3_0[] = {1, 2, 3, 4};
    int g3_1[] = {5, 6, 7, 8};
    int *g3[] = {g3_0, g3_1};
    int cs3[] = {4, 4};
    int n3 = -1;
    int *r3 = zigzagTraversal(g3, 2, cs3, &n3);
    CHECK_EQ_INT(n3, 4);
    int e3[] = {1, 3, 8, 6};
    CHECK_INT_ARRAY(r3, e3, 4);

    puts("3417. Zigzag Grid Traversal With Skip: OK");
    return 0;
}
