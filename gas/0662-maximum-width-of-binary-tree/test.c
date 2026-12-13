#include "leetcode.h"
#include "test_util.h"

static struct TreeNode pool[64];
static int used;

static struct TreeNode *mk(int v)
{
    struct TreeNode *n = &pool[used++];
    n->val = v;
    n->left = n->right = NULL;
    return n;
}

int main(void)
{
    struct TreeNode *a = mk(1);
    a->left = mk(3);
    a->right = mk(2);
    a->left->left = mk(5);
    a->left->right = mk(3);
    a->right->right = mk(9);
    CHECK_EQ_INT(widthOfBinaryTree(a), 4);

    used = 0;
    struct TreeNode *b = mk(1);
    b->left = mk(3);
    b->right = mk(2);
    b->left->left = mk(5);
    b->right->right = mk(9);
    b->left->left->left = mk(6);
    b->right->right->left = mk(7);
    CHECK_EQ_INT(widthOfBinaryTree(b), 7);

    used = 0;
    struct TreeNode *c = mk(1);
    c->left = mk(3);
    c->right = mk(2);
    c->left->left = mk(5);
    CHECK_EQ_INT(widthOfBinaryTree(c), 2);

    used = 0;
    CHECK_EQ_INT(widthOfBinaryTree(mk(1)), 1);

    CHECK_EQ_INT(widthOfBinaryTree(NULL), 0);

    puts("662. Maximum Width of Binary Tree: OK");
    return 0;
}
