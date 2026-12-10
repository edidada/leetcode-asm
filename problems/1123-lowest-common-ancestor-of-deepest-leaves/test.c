#include "leetcode.h"
#include "test_util.h"

struct TreeNode *lcaDeepestLeaves(struct TreeNode *root);

int main(void)
{
    struct TreeNode a1 = {3, NULL, NULL};
    struct TreeNode a2 = {5, NULL, NULL};
    struct TreeNode a3 = {1, NULL, NULL};
    struct TreeNode a4 = {6, NULL, NULL};
    struct TreeNode a5 = {2, NULL, NULL};
    struct TreeNode a6 = {7, NULL, NULL};
    struct TreeNode a7 = {4, NULL, NULL};
    struct TreeNode a8 = {0, NULL, NULL};
    struct TreeNode a9 = {8, NULL, NULL};
    a1.left = &a2;
    a1.right = &a3;
    a2.left = &a4;
    a2.right = &a5;
    a5.left = &a6;
    a5.right = &a7;
    a3.left = &a8;
    a3.right = &a9;
    CHECK(lcaDeepestLeaves(&a1) == &a5);

    struct TreeNode b1 = {1, NULL, NULL};
    CHECK(lcaDeepestLeaves(&b1) == &b1);

    struct TreeNode c1 = {0, NULL, NULL};
    struct TreeNode c2 = {1, NULL, NULL};
    struct TreeNode c3 = {3, NULL, NULL};
    struct TreeNode c4 = {2, NULL, NULL};
    c1.left = &c2;
    c1.right = &c3;
    c2.right = &c4;
    CHECK(lcaDeepestLeaves(&c1) == &c4);

    struct TreeNode d1 = {0, NULL, NULL};
    struct TreeNode d2 = {1, NULL, NULL};
    struct TreeNode d3 = {2, NULL, NULL};
    struct TreeNode d4 = {3, NULL, NULL};
    d1.left = &d2;
    d1.right = &d3;
    d3.left = &d4;
    CHECK(lcaDeepestLeaves(&d1) == &d4);
    puts("1123. Lowest Common Ancestor of Deepest Leaves: OK");
    return 0;
}