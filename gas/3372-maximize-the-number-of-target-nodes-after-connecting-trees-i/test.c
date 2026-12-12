#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *maxTargetNodes(int **edges1, int edges1Size, int *edges1ColSize,
                    int **edges2, int edges2Size, int *edges2ColSize,
                    int k, int *returnSize);

int main(void)
{
    int a0[] = {0, 1};
    int a1[] = {0, 2};
    int a2[] = {2, 3};
    int a3[] = {2, 4};
    int *e1[] = {a0, a1, a2, a3};

    int b0[] = {0, 1};
    int b1[] = {0, 2};
    int b2[] = {0, 3};
    int b3[] = {2, 7};
    int b4[] = {1, 4};
    int b5[] = {4, 5};
    int b6[] = {4, 6};
    int *e2[] = {b0, b1, b2, b3, b4, b5, b6};

    int c1 = 2, c2 = 2, sz = 0;
    int *r1 = maxTargetNodes(e1, 4, &c1, e2, 7, &c2, 2, &sz);
    int exp1[] = {9, 7, 9, 8, 8};
    CHECK_EQ_INT(sz, 5);
    CHECK_INT_ARRAY(r1, exp1, 5);

    int d0[] = {0, 1};
    int d1[] = {0, 2};
    int d2[] = {0, 3};
    int d3[] = {0, 4};
    int *e3[] = {d0, d1, d2, d3};

    int f0[] = {0, 1};
    int f1[] = {1, 2};
    int f2[] = {2, 3};
    int *e4[] = {f0, f1, f2};

    int *r2 = maxTargetNodes(e3, 4, &c1, e4, 3, &c2, 1, &sz);
    int exp2[] = {6, 3, 3, 3, 3};
    CHECK_EQ_INT(sz, 5);
    CHECK_INT_ARRAY(r2, exp2, 5);

    int *r3 = maxTargetNodes(e3, 4, &c1, e4, 3, &c2, 0, &sz);
    int exp3[] = {1, 1, 1, 1, 1};
    CHECK_EQ_INT(sz, 5);
    CHECK_INT_ARRAY(r3, exp3, 5);

    puts("3372. Maximize the Number of Target Nodes After Connecting Trees I: OK");
    return 0;
}
