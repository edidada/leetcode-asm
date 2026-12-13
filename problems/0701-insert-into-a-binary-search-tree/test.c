#include "leetcode.h"
#include "test_util.h"

struct TreeNode *insertIntoBST(struct TreeNode *root, int val);

int main(void)
{
    struct TreeNode *root = insertIntoBST(NULL, 4);
    CHECK(root != NULL);
    CHECK_EQ_INT(root->val, 4);
    CHECK(root->left == NULL);
    CHECK(root->right == NULL);

    root = insertIntoBST(root, 2);
    root = insertIntoBST(root, 7);
    root = insertIntoBST(root, 1);
    root = insertIntoBST(root, 3);

    CHECK_EQ_INT(root->val, 4);
    CHECK_EQ_INT(root->left->val, 2);
    CHECK_EQ_INT(root->left->left->val, 1);
    CHECK_EQ_INT(root->left->right->val, 3);
    CHECK_EQ_INT(root->right->val, 7);
    CHECK(root->right->right == NULL);

    puts("701. Insert into a Binary Search Tree: OK");
    return 0;
}
