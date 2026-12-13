#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    struct NaryNode n5 = {5, 0, 0};
    struct NaryNode n6 = {6, 0, 0};
    struct NaryNode *c3[] = {&n5, &n6};
    struct NaryNode n3 = {3, 2, c3};
    struct NaryNode n2 = {2, 0, 0};
    struct NaryNode n4 = {4, 0, 0};
    struct NaryNode *c1[] = {&n3, &n2, &n4};
    struct NaryNode n1 = {1, 3, c1};

    int size = 0;
    int *cols = 0;
    int **r = levelOrderNary(&n1, &size, &cols);
    CHECK_EQ_INT(size, 3);
    CHECK_EQ_INT(cols[0], 1);
    CHECK_EQ_INT(cols[1], 3);
    CHECK_EQ_INT(cols[2], 2);
    CHECK_EQ_INT(r[0][0], 1);
    CHECK_EQ_INT(r[1][0], 3);
    CHECK_EQ_INT(r[1][1], 2);
    CHECK_EQ_INT(r[1][2], 4);
    CHECK_EQ_INT(r[2][0], 5);
    CHECK_EQ_INT(r[2][1], 6);

    struct NaryNode leaf = {9, 0, 0};
    r = levelOrderNary(&leaf, &size, &cols);
    CHECK_EQ_INT(size, 1);
    CHECK_EQ_INT(cols[0], 1);
    CHECK_EQ_INT(r[0][0], 9);

    r = levelOrderNary(0, &size, &cols);
    CHECK_EQ_INT(size, 0);

    puts("429. N-ary Tree Level Order Traversal: OK");
    return 0;
}