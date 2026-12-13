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
    struct TreeNode *a = mk(5);
    a->left = mk(4);
    a->right = mk(5);
    a->left->left = mk(1);
    a->left->right = mk(1);
    a->right->right = mk(5);
    CHECK_EQ_INT(longestUnivaluePath(a), 2);

    used = 0;
    struct TreeNode *b = mk(1);
    b->left = mk(4);
    b->right = mk(5);
    b->left->left = mk(4);
    b->left->right = mk(4);
    b->right->left = mk(5);
    CHECK_EQ_INT(longestUnivaluePath(b), 2);

    used = 0;
    CHECK_EQ_INT(longestUnivaluePath(mk(1)), 0);

    used = 0;
    struct TreeNode *c = mk(1);
    c->left = mk(1);
    c->right = mk(1);
    c->left->left = mk(1);
    c->left->right = mk(1);
    CHECK_EQ_INT(longestUnivaluePath(c), 2);

    puts("687. Longest Univalue Path: OK");
    return 0;
}
