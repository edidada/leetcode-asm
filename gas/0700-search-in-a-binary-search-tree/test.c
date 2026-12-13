#include "leetcode.h"
#include "test_util.h"

static struct TreeNode pool[32];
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
    struct TreeNode *r = mk(4);
    r->left = mk(2);
    r->right = mk(7);
    r->left->left = mk(1);
    r->left->right = mk(3);

    struct TreeNode *h = searchBST(r, 2);
    CHECK(h != NULL);
    CHECK_EQ_INT(h->val, 2);
    CHECK_EQ_INT(h->left->val, 1);
    CHECK_EQ_INT(h->right->val, 3);

    CHECK(searchBST(r, 5) == NULL);

    struct TreeNode *t = searchBST(r, 4);
    CHECK(t == r);

    used = 0;
    CHECK(searchBST(mk(1), 1) != NULL);

    puts("700. Search in a Binary Search Tree: OK");
    return 0;
}
