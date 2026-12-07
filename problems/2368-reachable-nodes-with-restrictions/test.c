#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int reachableNodes(int n, int **edges, int edgesSize, int *edgesColSize,
                   int *restricted, int restrictedSize);

int main(void)
{
    int e0[] = {0, 1};
    int e1[] = {0, 2};
    int e2[] = {1, 3};
    int e3[] = {2, 4};
    int *edges1[] = {e0, e1, e2, e3};
    int cols1[] = {2, 2, 2, 2};
    int r1[] = {2};
    CHECK_EQ_INT(reachableNodes(5, edges1, 4, cols1, r1, 1), 3);

    int f0[] = {0, 1};
    int f1[] = {1, 2};
    int f2[] = {2, 3};
    int *edges2[] = {f0, f1, f2};
    int cols2[] = {2, 2, 2};
    int r2[] = {3};
    CHECK_EQ_INT(reachableNodes(4, edges2, 3, cols2, r2, 1), 3);

    int g0[] = {0, 1};
    int g1[] = {0, 2};
    int *edges3[] = {g0, g1};
    int cols3[] = {2, 2};
    int r3[] = {1};
    CHECK_EQ_INT(reachableNodes(3, edges3, 2, cols3, r3, 1), 2);

    int *edges4[1] = {0};
    int cols4[1] = {2};
    int r4[1] = {0};
    CHECK_EQ_INT(reachableNodes(1, edges4, 0, cols4, r4, 0), 1);

    puts("2368. Reachable Nodes With Restrictions: OK");
    return 0;
}
