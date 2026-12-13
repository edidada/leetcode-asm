#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int nums[] = {3, 2, 1, 6, 0, 5};
    struct TreeNode *root = constructMaximumBinaryTree(nums, 6);
    CHECK(root != 0);
    CHECK_EQ_INT(root->val, 6);
    CHECK(root->left != 0 && root->left->val == 3);
    CHECK(root->right != 0 && root->right->val == 5);
    CHECK(root->left->right != 0 && root->left->right->val == 2);
    CHECK(root->right->left != 0 && root->right->left->val == 0);

    int one[] = {1};
    struct TreeNode *r2 = constructMaximumBinaryTree(one, 1);
    CHECK(r2 != 0 && r2->val == 1 && r2->left == 0 && r2->right == 0);

    puts("654. Maximum Binary Tree: OK");
    return 0;
}