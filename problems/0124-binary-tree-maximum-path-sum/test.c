#include "leetcode.h"
#include "test_util.h"

int maxPathSum(struct TreeNode *root);

int main(void)
{
    struct TreeNode n15 = {15, NULL, NULL};
    struct TreeNode n7 = {7, NULL, NULL};
    struct TreeNode n20 = {20, &n15, &n7};
    struct TreeNode n9 = {9, NULL, NULL};
    struct TreeNode root = {-10, &n9, &n20};
    CHECK_EQ_INT(maxPathSum(&root), 42);

    struct TreeNode neg = {-3, NULL, NULL};
    CHECK_EQ_INT(maxPathSum(&neg), -3);

    struct TreeNode b = {2, NULL, NULL};
    struct TreeNode a = {-1, &b, NULL};
    CHECK_EQ_INT(maxPathSum(&a), 2);

    puts("124. Binary Tree Maximum Path Sum: OK");
    return 0;
}