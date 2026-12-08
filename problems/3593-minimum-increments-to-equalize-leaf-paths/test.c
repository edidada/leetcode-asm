#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minIncrease(int n, int **edges, int edgesSize, int *edgesColSize,
                int *cost, int costSize);

int main(void)
{
    int e1a[] = {0, 1};
    int e1b[] = {0, 2};
    int *e1[] = {e1a, e1b};
    int c1[] = {2, 2};
    int cost1[] = {2, 1, 3};
    CHECK_EQ_INT(minIncrease(3, e1, 2, c1, cost1, 3), 1);

    int e2a[] = {0, 1};
    int e2b[] = {1, 2};
    int *e2[] = {e2a, e2b};
    int c2[] = {2, 2};
    int cost2[] = {5, 1, 4};
    CHECK_EQ_INT(minIncrease(3, e2, 2, c2, cost2, 3), 0);

    int e3a[] = {0, 4};
    int e3b[] = {0, 1};
    int e3c[] = {1, 2};
    int e3d[] = {1, 3};
    int *e3[] = {e3a, e3b, e3c, e3d};
    int c3[] = {2, 2, 2, 2};
    int cost3[] = {3, 4, 1, 1, 7};
    CHECK_EQ_INT(minIncrease(5, e3, 4, c3, cost3, 5), 1);

    int e4a[] = {0, 1};
    int *e4[] = {e4a};
    int c4[] = {2};
    int cost4[] = {1, 2};
    CHECK_EQ_INT(minIncrease(2, e4, 1, c4, cost4, 2), 0);

    int e5a[] = {0, 1};
    int e5b[] = {0, 2};
    int e5c[] = {0, 3};
    int *e5[] = {e5a, e5b, e5c};
    int c5[] = {2, 2, 2};
    int cost5[] = {1, 1, 2, 3};
    CHECK_EQ_INT(minIncrease(4, e5, 3, c5, cost5, 4), 2);

    int e6a[] = {0, 1};
    int e6b[] = {1, 2};
    int e6c[] = {0, 3};
    int *e6[] = {e6a, e6b, e6c};
    int c6[] = {2, 2, 2};
    int cost6[] = {1, 1, 5, 3};
    CHECK_EQ_INT(minIncrease(4, e6, 3, c6, cost6, 4), 1);

    int e7a[] = {0, 1};
    int e7b[] = {0, 2};
    int *e7[] = {e7a, e7b};
    int c7[] = {2, 2};
    int cost7[] = {1, 2, 2};
    CHECK_EQ_INT(minIncrease(3, e7, 2, c7, cost7, 3), 0);

    puts("3593. Minimum Increments to Equalize Leaf Paths: OK");
    return 0;
}
