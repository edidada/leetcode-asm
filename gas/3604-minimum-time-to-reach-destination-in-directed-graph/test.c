#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *minTime(int n, int **edges, int edgesSize, int *edgesColSize,
             int *returnSize);

int main(void)
{
    int size = 0;

    int e1a[] = {0, 1, 0, 1};
    int e1b[] = {1, 2, 2, 5};
    int *g1[] = {e1a, e1b};
    int c1[] = {4, 4};
    int *r1 = minTime(3, g1, 2, c1, &size);
    CHECK_EQ_INT(size, 1);
    CHECK_EQ_INT(r1[0], 3);

    int e2a[] = {0, 1, 0, 3};
    int e2b[] = {1, 3, 7, 8};
    int e2c[] = {0, 2, 1, 5};
    int e2d[] = {2, 3, 4, 7};
    int *g2[] = {e2a, e2b, e2c, e2d};
    int c2[] = {4, 4, 4, 4};
    int *r2 = minTime(4, g2, 4, c2, &size);
    CHECK_EQ_INT(size, 1);
    CHECK_EQ_INT(r2[0], 5);

    int e3a[] = {1, 0, 1, 3};
    int e3b[] = {1, 2, 3, 5};
    int *g3[] = {e3a, e3b};
    int c3[] = {4, 4};
    int *r3 = minTime(3, g3, 2, c3, &size);
    CHECK_EQ_INT(size, 1);
    CHECK_EQ_INT(r3[0], -1);

    int *r4 = minTime(1, NULL, 0, NULL, &size);
    CHECK_EQ_INT(size, 1);
    CHECK_EQ_INT(r4[0], 0);

    puts("3604. Minimum Time to Reach Destination in Directed Graph: OK");
    return 0;
}
