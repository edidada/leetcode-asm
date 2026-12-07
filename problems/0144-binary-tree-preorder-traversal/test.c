#include "leetcode.h"
#include "test_util.h"

int *preorderTraversal(struct TreeNode *root, int *returnSize);

int main(void)
{
    int sz = 0;
    struct TreeNode a = {1, NULL, NULL};
    struct TreeNode b = {2, NULL, NULL};
    struct TreeNode c = {3, NULL, NULL};
    a.right = &b;
    b.left = &c;
    int e1[] = {1, 2, 3};
    int *r = preorderTraversal(&a, &sz);
    CHECK_EQ_INT(sz, 3);
    CHECK_INT_ARRAY(r, e1, 3);

    r = preorderTraversal(NULL, &sz);
    CHECK_EQ_INT(sz, 0);

    struct TreeNode d = {1, NULL, NULL};
    struct TreeNode e = {2, NULL, NULL};
    d.left = &e;
    int e2[] = {1, 2};
    r = preorderTraversal(&d, &sz);
    CHECK_EQ_INT(sz, 2);
    CHECK_INT_ARRAY(r, e2, 2);

    puts("144. Binary Tree Preorder Traversal: OK");
    return 0;
}
