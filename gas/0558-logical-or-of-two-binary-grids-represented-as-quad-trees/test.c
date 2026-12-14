#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    struct QNode a = {1, 1, NULL, NULL, NULL, NULL};
    struct QNode b = {0, 1, NULL, NULL, NULL, NULL};
    struct QNode *r1 = quadTreeOr(&a, &b);
    CHECK_EQ_INT(r1->isLeaf, 1);
    CHECK_EQ_INT(r1->val, 1);

    struct QNode z = {0, 1, NULL, NULL, NULL, NULL};
    struct QNode *r2 = quadTreeOr(&z, &z);
    CHECK_EQ_INT(r2->isLeaf, 1);
    CHECK_EQ_INT(r2->val, 0);

    struct QNode l0 = {0, 1, NULL, NULL, NULL, NULL};
    struct QNode l1 = {1, 1, NULL, NULL, NULL, NULL};
    struct QNode p1 = {1, 0, &l0, &l1, &l0, &l1};
    struct QNode p2 = {1, 0, &l0, &l0, &l1, &l1};
    struct QNode *r3 = quadTreeOr(&p1, &p2);
    CHECK_EQ_INT(r3->isLeaf, 0);
    CHECK_EQ_INT(r3->topLeft->val, 0);
    CHECK_EQ_INT(r3->topRight->val, 1);
    CHECK_EQ_INT(r3->bottomLeft->val, 1);
    CHECK_EQ_INT(r3->bottomRight->val, 1);

    struct QNode *r4 = quadTreeOr(&l1, &p1);
    CHECK_EQ_INT(r4->isLeaf, 1);
    CHECK_EQ_INT(r4->val, 1);

    struct QNode *r5 = quadTreeOr(&p1, &l0);
    CHECK_EQ_INT(r5->isLeaf, 0);
    CHECK_EQ_INT(r5->topRight->val, 1);
    puts("558. Logical OR of Two Binary Grids Represented as Quad-Trees: OK");
    return 0;
}
