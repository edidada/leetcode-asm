#include "leetcode.h"
#include "test_util.h"

int isValidBST(struct TreeNode *root);

int main(void)
{
    struct TreeNode a = {2, NULL, NULL};
    struct TreeNode b = {1, NULL, NULL};
    struct TreeNode c = {3, NULL, NULL};
    a.left = &b;
    a.right = &c;
    CHECK_EQ_INT(isValidBST(&a), 1);

    struct TreeNode d = {5, NULL, NULL};
    struct TreeNode e = {1, NULL, NULL};
    struct TreeNode f = {4, NULL, NULL};
    struct TreeNode g = {3, NULL, NULL};
    struct TreeNode h = {6, NULL, NULL};
    d.left = &e;
    d.right = &f;
    f.left = &g;
    f.right = &h;
    CHECK_EQ_INT(isValidBST(&d), 0);

    struct TreeNode i = {1, NULL, NULL};
    CHECK_EQ_INT(isValidBST(&i), 1);

    struct TreeNode j = {2147483647, NULL, NULL};
    CHECK_EQ_INT(isValidBST(&j), 1);

    CHECK_EQ_INT(isValidBST(NULL), 1);

    puts("98. Validate Binary Search Tree: OK");
    return 0;
}
