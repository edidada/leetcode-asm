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
    struct TreeNode *r = mk(3);
    r->left = mk(0);
    r->right = mk(4);
    r->left->right = mk(2);
    r->left->right->left = mk(1);
    struct TreeNode *t = trimBST(r, 1, 3);
    CHECK_EQ_INT(t->val, 3);
    CHECK(t->right == NULL);
    CHECK_EQ_INT(t->left->val, 2);
    CHECK(t->left->right == NULL);
    CHECK_EQ_INT(t->left->left->val, 1);
    CHECK(t->left->left->left == NULL);

    used = 0;
    struct TreeNode *s = mk(1);
    s->right = mk(2);
    struct TreeNode *u = trimBST(s, 1, 2);
    CHECK_EQ_INT(u->val, 1);
    CHECK_EQ_INT(u->right->val, 2);

    used = 0;
    struct TreeNode *v = mk(5);
    v->left = mk(3);
    struct TreeNode *w = trimBST(v, 3, 4);
    CHECK_EQ_INT(w->val, 3);
    CHECK(w->left == NULL);

    used = 0;
    CHECK(trimBST(mk(1), 2, 3) == NULL);

    puts("669. Trim a Binary Search Tree: OK");
    return 0;
}
