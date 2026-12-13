#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    int e1a[] = {1, 2}, e1b[] = {1, 3}, e1c[] = {2, 3};
    int *e1[] = {e1a, e1b, e1c};
    int c1[3] = {2, 2, 2};
    int *r1 = findRedundantConnection(e1, 3, c1);
    CHECK_EQ_INT(r1[0], 2);
    CHECK_EQ_INT(r1[1], 3);

    int e2a[] = {1, 2}, e2b[] = {2, 3}, e2c[] = {3, 4}, e2d[] = {1, 4}, e2e[] = {1, 5};
    int *e2[] = {e2a, e2b, e2c, e2d, e2e};
    int c2[5] = {2, 2, 2, 2, 2};
    int *r2 = findRedundantConnection(e2, 5, c2);
    CHECK_EQ_INT(r2[0], 1);
    CHECK_EQ_INT(r2[1], 4);

    int e3a[] = {1, 2}, e3b[] = {2, 3}, e3c[] = {1, 3};
    int *e3[] = {e3a, e3b, e3c};
    int c3[3] = {2, 2, 2};
    int *r3 = findRedundantConnection(e3, 3, c3);
    CHECK_EQ_INT(r3[0], 1);
    CHECK_EQ_INT(r3[1], 3);
    puts("684. Redundant Connection: OK");
    return 0;
}