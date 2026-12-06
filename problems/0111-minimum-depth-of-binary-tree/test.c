#include "leetcode.h"
#include "test_util.h"

int minDepth(struct TreeNode *root);

int main(void)
{
    CHECK_EQ_INT(minDepth(NULL), 0);

    struct TreeNode n3 = {3, NULL, NULL};
    struct TreeNode n9 = {9, NULL, NULL};
    struct TreeNode n20 = {20, NULL, NULL};
    struct TreeNode n15 = {15, NULL, NULL};
    struct TreeNode n7 = {7, NULL, NULL};
    n20.left = &n15;
    n20.right = &n7;
    n3.left = &n9;
    n3.right = &n20;
    CHECK_EQ_INT(minDepth(&n3), 2);

    struct TreeNode c1 = {1, NULL, NULL};
    struct TreeNode c2 = {2, NULL, NULL};
    struct TreeNode c3 = {3, NULL, NULL};
    c1.right = &c2;
    c2.right = &c3;
    CHECK_EQ_INT(minDepth(&c1), 3);

    struct TreeNode d1 = {1, NULL, NULL};
    struct TreeNode d2 = {2, NULL, NULL};
    struct TreeNode d3 = {3, NULL, NULL};
    d1.left = &d2;
    d2.right = &d3;
    CHECK_EQ_INT(minDepth(&d1), 2);

    puts("111. Minimum Depth of Binary Tree: OK");
    return 0;
}
