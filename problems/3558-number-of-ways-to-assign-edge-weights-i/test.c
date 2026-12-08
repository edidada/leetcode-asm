#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int assignEdgeWeights(int **edges, int edgesSize, int *edgesColSize);

int main(void)
{
    int e1a[] = {1, 2};
    int *e1[] = {e1a};
    int c1[] = {2};
    CHECK_EQ_INT(assignEdgeWeights(e1, 1, c1), 1);

    int e2a[] = {1, 2};
    int e2b[] = {1, 3};
    int *e2[] = {e2a, e2b};
    int c2[] = {2, 2};
    CHECK_EQ_INT(assignEdgeWeights(e2, 2, c2), 1);

    int e3a[] = {1, 2};
    int e3b[] = {2, 3};
    int e3c[] = {2, 4};
    int *e3[] = {e3a, e3b, e3c};
    int c3[] = {2, 2, 2};
    CHECK_EQ_INT(assignEdgeWeights(e3, 3, c3), 2);

    int e4a[] = {1, 2};
    int e4b[] = {2, 3};
    int e4c[] = {3, 4};
    int e4d[] = {4, 5};
    int *e4[] = {e4a, e4b, e4c, e4d};
    int c4[] = {2, 2, 2, 2};
    CHECK_EQ_INT(assignEdgeWeights(e4, 4, c4), 8);

    int e5a[] = {1, 2};
    int e5b[] = {1, 3};
    int e5c[] = {1, 4};
    int *e5[] = {e5a, e5b, e5c};
    int c5[] = {2, 2, 2};
    CHECK_EQ_INT(assignEdgeWeights(e5, 3, c5), 1);

    puts("3558. Number of Ways to Assign Edge Weights I: OK");
    return 0;
}
