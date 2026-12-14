#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int r0[] = {1, 1, 1, 1};
    int r1[] = {1, 1, 1, 1};
    int r2[] = {1, 1, 1, 1};
    int r3[] = {1, 1, 1, 1};
    int **g1[4] = {r0, r1, r2, r3};
    int c1[4] = {4, 4, 4, 4};
    struct QNode *q1 = construct(g1, 4, c1);
    CHECK(q1 != NULL);
    CHECK_EQ_INT(q1->isLeaf, 1);
    CHECK_EQ_INT(q1->val, 1);

    int b0[] = {0, 1};
    int b1[] = {1, 0};
    int **g2[2] = {b0, b1};
    int c2[2] = {2, 2};
    struct QNode *q2 = construct(g2, 2, c2);
    CHECK_EQ_INT(q2->isLeaf, 0);
    CHECK_EQ_INT(q2->topLeft->isLeaf, 1);
    CHECK_EQ_INT(q2->topLeft->val, 0);
    CHECK_EQ_INT(q2->topRight->isLeaf, 1);
    CHECK_EQ_INT(q2->topRight->val, 1);
    CHECK_EQ_INT(q2->bottomLeft->isLeaf, 1);
    CHECK_EQ_INT(q2->bottomLeft->val, 1);
    CHECK_EQ_INT(q2->bottomRight->isLeaf, 1);
    CHECK_EQ_INT(q2->bottomRight->val, 0);

    int z0[] = {0, 0, 0, 0};
    int z1[] = {0, 0, 0, 0};
    int **g3[2] = {z0, z1};
    int c3[2] = {4, 4};
    struct QNode *q3 = construct(g3, 2, c3);
    CHECK_EQ_INT(q3->isLeaf, 1);
    CHECK_EQ_INT(q3->val, 0);
    puts("427. Construct Quad Tree: OK");
    return 0;
}
