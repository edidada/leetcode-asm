#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countGoodNodes(int **edges, int edgesSize, int *edgesColSize);

int main(void)
{
    int e1[] = {0, 1};
    int e2[] = {0, 2};
    int e3[] = {1, 3};
    int e4[] = {1, 4};
    int e5[] = {2, 5};
    int e6[] = {2, 6};
    int *g1[] = {e1, e2, e3, e4, e5, e6};
    int s1[] = {2, 2, 2, 2, 2, 2};
    CHECK_EQ_INT(countGoodNodes(g1, 6, s1), 7);

    int f1[] = {0, 1};
    int f2[] = {1, 2};
    int f3[] = {2, 3};
    int f4[] = {3, 4};
    int *g2[] = {f1, f2, f3, f4};
    int s2[] = {2, 2, 2, 2};
    CHECK_EQ_INT(countGoodNodes(g2, 4, s2), 5);

    int h1[] = {0, 1};
    int h2[] = {0, 2};
    int h3[] = {1, 3};
    int h4[] = {1, 4};
    int h5[] = {1, 5};
    int h6[] = {2, 6};
    int *g3[] = {h1, h2, h3, h4, h5, h6};
    int s3[] = {2, 2, 2, 2, 2, 2};
    CHECK_EQ_INT(countGoodNodes(g3, 6, s3), 6);

    CHECK_EQ_INT(countGoodNodes(NULL, 0, NULL), 1);

    puts("3249. Count the Number of Good Nodes: OK");
    return 0;
}
