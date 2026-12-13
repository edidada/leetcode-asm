#include "leetcode.h"
#include "test_util.h"

struct TreeNode *deleteNode450(struct TreeNode *root, int key);

int main(void)
{
    {
        struct TreeNode a = {5, NULL, NULL}, b = {3, NULL, NULL}, c = {6, NULL, NULL};
        struct TreeNode d = {2, NULL, NULL}, e = {4, NULL, NULL}, f = {7, NULL, NULL};
        a.left = &b; a.right = &c;
        b.left = &d; b.right = &e;
        c.right = &f;
        struct TreeNode *r = deleteNode450(&a, 3);
        CHECK_EQ_INT(r->val, 5);
        CHECK_EQ_INT(r->left->val, 4);
        CHECK_EQ_INT(r->left->left->val, 2);
        CHECK(r->left->right == NULL);
        CHECK_EQ_INT(r->right->val, 6);
        CHECK_EQ_INT(r->right->right->val, 7);
    }
    {
        struct TreeNode a = {5, NULL, NULL}, b = {3, NULL, NULL}, c = {6, NULL, NULL};
        a.left = &b; a.right = &c;
        struct TreeNode *r = deleteNode450(&a, 0);
        CHECK_EQ_INT(r->val, 5);
        CHECK_EQ_INT(r->left->val, 3);
        CHECK_EQ_INT(r->right->val, 6);
    }
    {
        struct TreeNode a = {5, NULL, NULL}, c = {6, NULL, NULL};
        a.right = &c;
        struct TreeNode *r = deleteNode450(&a, 5);
        CHECK_EQ_INT(r->val, 6);
        CHECK(r->left == NULL && r->right == NULL);
    }
    {
        CHECK(deleteNode450(NULL, 1) == NULL);
    }
    puts("450. Delete Node in a BST: OK");
    return 0;
}