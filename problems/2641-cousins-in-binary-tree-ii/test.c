#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

struct TreeNode {
    int val;
    struct TreeNode *left;
    struct TreeNode *right;
};

struct TreeNode *replaceValueInTree(struct TreeNode *root);

int main(void)
{
    struct TreeNode n1 = {1, NULL, NULL};
    struct TreeNode n10 = {10, NULL, NULL};
    struct TreeNode n7 = {7, NULL, NULL};
    struct TreeNode n4 = {4, &n1, &n10};
    struct TreeNode n9 = {9, NULL, &n7};
    struct TreeNode root = {5, &n4, &n9};

    struct TreeNode *r = replaceValueInTree(&root);
    CHECK(r == &root);
    CHECK_EQ_INT(r->val, 0);
    CHECK_EQ_INT(r->left->val, 0);
    CHECK_EQ_INT(r->right->val, 0);
    CHECK_EQ_INT(r->left->left->val, 7);
    CHECK_EQ_INT(r->left->right->val, 7);
    CHECK_EQ_INT(r->right->right->val, 11);
    CHECK(r->right->left == NULL);

    struct TreeNode single = {42, NULL, NULL};
    r = replaceValueInTree(&single);
    CHECK(r == &single);
    CHECK_EQ_INT(r->val, 0);

    CHECK(replaceValueInTree(NULL) == NULL);

    puts("2641. Cousins in Binary Tree II: OK");
    return 0;
}
