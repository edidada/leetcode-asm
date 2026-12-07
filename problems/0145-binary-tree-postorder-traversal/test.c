#include "leetcode.h"
#include "test_util.h"

int *postorderTraversal(struct TreeNode *root, int *returnSize);

int main(void)
{
    int sz = 0;
    struct TreeNode a = {1, NULL, NULL};
    struct TreeNode b = {2, NULL, NULL};
    struct TreeNode c = {3, NULL, NULL};
    a.right = &b;
    b.left = &c;
    int e1[] = {3, 2, 1};
    int *r = postorderTraversal(&a, &sz);
    CHECK_EQ_INT(sz, 3);
    CHECK_INT_ARRAY(r, e1, 3);

    r = postorderTraversal(NULL, &sz);
    CHECK_EQ_INT(sz, 0);

    struct TreeNode d = {1, NULL, NULL};
    int e2[] = {1};
    r = postorderTraversal(&d, &sz);
    CHECK_EQ_INT(sz, 1);
    CHECK_INT_ARRAY(r, e2, 1);

    puts("145. Binary Tree Postorder Traversal: OK");
    return 0;
}
