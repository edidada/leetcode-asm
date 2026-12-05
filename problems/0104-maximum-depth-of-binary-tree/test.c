#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    struct TreeNode n3 = {3, NULL, NULL};
    struct TreeNode n9 = {9, NULL, NULL};
    struct TreeNode n20 = {20, NULL, NULL};
    struct TreeNode n15 = {15, NULL, NULL};
    struct TreeNode n7 = {7, NULL, NULL};
    n20.left = &n15;
    n20.right = &n7;
    n3.left = &n9;
    n3.right = &n20;
    CHECK_EQ_INT(maxDepth(&n3), 3);

    CHECK_EQ_INT(maxDepth(NULL), 0);

    struct TreeNode single = {1, NULL, NULL};
    CHECK_EQ_INT(maxDepth(&single), 1);

    struct TreeNode c1 = {1, NULL, NULL};
    struct TreeNode c2 = {2, NULL, NULL};
    struct TreeNode c3 = {3, NULL, NULL};
    struct TreeNode c4 = {4, NULL, NULL};
    struct TreeNode c5 = {5, NULL, NULL};
    c1.left = &c2;
    c2.left = &c3;
    c3.left = &c4;
    c4.left = &c5;
    CHECK_EQ_INT(maxDepth(&c1), 5);

    struct TreeNode d1 = {1, NULL, NULL};
    struct TreeNode d2 = {2, NULL, NULL};
    struct TreeNode d3 = {3, NULL, NULL};
    d1.right = &d2;
    d2.right = &d3;
    CHECK_EQ_INT(maxDepth(&d1), 3);

    puts("104. Maximum Depth of Binary Tree: OK");
    return 0;
}
