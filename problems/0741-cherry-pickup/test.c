#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a0[] = {0, 1, -1};
    int a1[] = {1, 0, -1};
    int a2[] = {1, 1, 1};
    int *g1[3] = {a0, a1, a2};
    int c1[3] = {3, 3, 3};
    CHECK_EQ_INT(cherryPickup(g1, 3, c1), 5);

    int b0[] = {0, 1};
    int b1[] = {1, 0};
    int *g2[2] = {b0, b1};
    int c2[2] = {2, 2};
    CHECK_EQ_INT(cherryPickup(g2, 2, c2), 2);

    int d0[] = {0, -1};
    int d1[] = {-1, 0};
    int *g3[2] = {d0, d1};
    CHECK_EQ_INT(cherryPickup(g3, 2, c2), 0);

    int e0[] = {1, 1};
    int e1[] = {1, 1};
    int *g4[2] = {e0, e1};
    CHECK_EQ_INT(cherryPickup(g4, 2, c2), 4);
    puts("741. Cherry Pickup: OK");
    return 0;
}