#include "leetcode.h"
#include "test_util.h"

struct TreeNode *lowestCommonAncestor(struct TreeNode *root, struct TreeNode *p, struct TreeNode *q);

int main(void)
{
    struct TreeNode n6 = {6, NULL, NULL};
    struct TreeNode n2 = {2, NULL, NULL};
    struct TreeNode n8 = {8, NULL, NULL};
    struct TreeNode n0 = {0, NULL, NULL};
    struct TreeNode n4 = {4, NULL, NULL};
    struct TreeNode n7 = {7, NULL, NULL};
    struct TreeNode n9 = {9, NULL, NULL};
    struct TreeNode n3 = {3, NULL, NULL};
    struct TreeNode n5 = {5, NULL, NULL};
    n6.left = &n2;
    n6.right = &n8;
    n2.left = &n0;
    n2.right = &n4;
    n8.left = &n7;
    n8.right = &n9;
    n4.left = &n3;
    n4.right = &n5;

    CHECK_EQ_INT(lowestCommonAncestor(&n6, &n2, &n8)->val, 6);
    CHECK_EQ_INT(lowestCommonAncestor(&n6, &n2, &n4)->val, 2);
    CHECK_EQ_INT(lowestCommonAncestor(&n6, &n3, &n5)->val, 4);

    puts("236. Lowest Common Ancestor of a Binary Search Tree: OK");
    return 0;
}
