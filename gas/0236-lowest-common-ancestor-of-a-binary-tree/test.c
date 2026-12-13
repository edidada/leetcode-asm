#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    struct TreeNode n7 = {7, 0, 0};
    struct TreeNode n4 = {4, 0, 0};
    struct TreeNode n2 = {2, &n7, &n4};
    struct TreeNode n6 = {6, 0, 0};
    struct TreeNode n5 = {5, &n6, &n2};
    struct TreeNode n1 = {1, 0, 0};
    struct TreeNode n0 = {0, 0, 0};
    struct TreeNode n8 = {8, 0, 0};
    struct TreeNode n3 = {3, &n5, &n1};
    n1.left = &n0;
    n1.right = &n8;

    CHECK(lowestCommonAncestor(&n3, &n5, &n1) == &n3);
    CHECK(lowestCommonAncestor(&n3, &n5, &n4) == &n5);
    CHECK(lowestCommonAncestor(&n3, &n6, &n4) == &n5);
    CHECK(lowestCommonAncestor(&n3, &n7, &n7) == &n7);
    CHECK(lowestCommonAncestor(&n3, &n0, &n8) == &n1);

    puts("236. Lowest Common Ancestor of a Binary Tree: OK");
    return 0;
}