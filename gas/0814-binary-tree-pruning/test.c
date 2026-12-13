#include "leetcode.h"
#include "test_util.h"

struct TreeNode *pruneTree(struct TreeNode *root);

int main(void)
{
    struct TreeNode z1 = {0, NULL, NULL};
    struct TreeNode z2 = {0, NULL, NULL};
    struct TreeNode z3 = {0, NULL, NULL};
    struct TreeNode o1 = {1, NULL, NULL};
    struct TreeNode one = {1, &z1, &z2};
    struct TreeNode zero = {0, &one, &z3};
    struct TreeNode *r = pruneTree(&zero);
    CHECK(r != NULL);
    CHECK_EQ_INT(r->val, 0);
    CHECK(r->left != NULL);
    CHECK_EQ_INT(r->left->val, 1);
    CHECK(r->left->left == NULL);
    CHECK(r->left->right == NULL);
    CHECK(r->right == NULL);

    struct TreeNode b0 = {0, NULL, &o1};
    struct TreeNode *r2 = pruneTree(&b0);
    CHECK(r2 != NULL);
    CHECK_EQ_INT(r2->val, 0);
    CHECK(r2->left == NULL);
    CHECK(r2->right != NULL);
    CHECK_EQ_INT(r2->right->val, 1);

    CHECK(pruneTree(&z1) == NULL);

    puts("814. Binary Tree Pruning: OK");
    return 0;
}
