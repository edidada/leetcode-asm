#include "leetcode.h"
#include "test_util.h"

struct TreeNode *lowestCommonAncestor(struct TreeNode *root, struct TreeNode *p, struct TreeNode *q);

int main(void)
{
    struct TreeNode n0 = {0, NULL, NULL};
    struct TreeNode n2 = {2, NULL, NULL};
    struct TreeNode n4 = {4, NULL, NULL};
    struct TreeNode n6 = {6, NULL, NULL};
    struct TreeNode n8 = {8, NULL, NULL};
    struct TreeNode n7 = {7, NULL, NULL};
    struct TreeNode n9 = {9, NULL, NULL};
    n2.left = &n0;
    n2.right = &n4;
    n6.left = &n2;
    n6.right = &n8;
    n8.left = &n7;
    n8.right = &n9;

    CHECK(lowestCommonAncestor(&n6, &n2, &n4) == &n2);
    CHECK(lowestCommonAncestor(&n6, &n2, &n8) == &n6);
    CHECK(lowestCommonAncestor(&n6, &n0, &n9) == &n6);
    CHECK(lowestCommonAncestor(&n6, &n7, &n9) == &n8);

    puts("235. Lowest Common Ancestor of a Binary Search Tree: OK");
    return 0;
}
