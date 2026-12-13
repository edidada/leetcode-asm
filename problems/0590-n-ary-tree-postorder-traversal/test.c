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
    int *r = postorderNary(&n1, &size);
    int exp[] = {5, 6, 3, 2, 4, 1};
    CHECK_EQ_INT(size, 6);
    CHECK_INT_ARRAY(r, exp, 6);

    struct NaryNode leaf = {9, 0, 0};
    r = postorderNary(&leaf, &size);
    CHECK_EQ_INT(size, 1);
    CHECK_EQ_INT(r[0], 9);

    r = postorderNary(0, &size);
    CHECK_EQ_INT(size, 0);

    puts("590. N-ary Tree Postorder Traversal: OK");
    return 0;
}