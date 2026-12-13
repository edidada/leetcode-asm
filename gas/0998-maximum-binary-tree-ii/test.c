#include "leetcode.h"
#include "test_util.h"

struct TreeNode *insertIntoMaxTree(struct TreeNode *root, int val);

int main(void)
{
    struct TreeNode l1 = {1, NULL, NULL};
    struct TreeNode r4 = {4, NULL, NULL};
    struct TreeNode root = {5, &l1, &r4};

    struct TreeNode *r = insertIntoMaxTree(&root, 3);
    CHECK(r == &root);
    CHECK_EQ_INT(root.val, 5);
    CHECK(root.left == &l1);
    CHECK(root.right == &r4);
    CHECK(r4.right != NULL);
    CHECK_EQ_INT(r4.right->val, 3);
    CHECK(r4.right->left == NULL);
    CHECK(r4.right->right == NULL);

    struct TreeNode *r2 = insertIntoMaxTree(&root, 9);
    CHECK(r2 != &root);
    CHECK_EQ_INT(r2->val, 9);
    CHECK(r2->left == &root);
    CHECK(r2->right == NULL);

    struct TreeNode *r3 = insertIntoMaxTree(&root, 0);
    CHECK(r3 == &root);
    CHECK(root.right == &r4);
    CHECK(r4.right != NULL);
    CHECK_EQ_INT(r4.right->val, 3);
    CHECK(r4.right->right != NULL);
    CHECK_EQ_INT(r4.right->right->val, 0);

    puts("998. Maximum Binary Tree II: OK");
    return 0;
}
