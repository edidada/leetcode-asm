#include "leetcode.h"
#include "test_util.h"

int *inorderTraversal(struct TreeNode *root, int *returnSize);

int main(void)
{
    int sz = 0;

    struct TreeNode n1 = {1, NULL, NULL};
    struct TreeNode n2 = {2, NULL, NULL};
    struct TreeNode n3 = {3, NULL, NULL};
    n1.right = &n2;
    n2.left = &n3;
    int e1[] = {1, 3, 2};
    int *r = inorderTraversal(&n1, &sz);
    CHECK_EQ_INT(sz, 3);
    CHECK_INT_ARRAY(r, e1, 3);

    r = inorderTraversal(NULL, &sz);
    CHECK_EQ_INT(sz, 0);

    struct TreeNode s = {7, NULL, NULL};
    int e3[] = {7};
    r = inorderTraversal(&s, &sz);
    CHECK_EQ_INT(sz, 1);
    CHECK_INT_ARRAY(r, e3, 1);

    struct TreeNode a = {2, NULL, NULL};
    struct TreeNode b = {1, NULL, NULL};
    struct TreeNode c = {3, NULL, NULL};
    a.left = &b;
    a.right = &c;
    int e4[] = {1, 2, 3};
    r = inorderTraversal(&a, &sz);
    CHECK_EQ_INT(sz, 3);
    CHECK_INT_ARRAY(r, e4, 3);

    puts("94. Binary Tree Inorder Traversal: OK");
    return 0;
}
