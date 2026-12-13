#include "leetcode.h"
#include "test_util.h"

struct TreeNode *subtreeWithAllDeepest(struct TreeNode *root);

static struct TreeNode pool[16];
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
    used = 0;
    struct TreeNode *r3 = mk(3), *n5 = mk(5), *n1 = mk(1), *n6 = mk(6);
    struct TreeNode *n2 = mk(2), *n0 = mk(0), *n8 = mk(8), *n7 = mk(7), *n4 = mk(4);
    r3->left = n5; r3->right = n1;
    n5->left = n6; n5->right = n2;
    n1->left = n0; n1->right = n8;
    n2->left = n7; n2->right = n4;
    CHECK(subtreeWithAllDeepest(r3) == n2, "expect subtree 2");

    used = 0;
    struct TreeNode *x0 = mk(0), *x1 = mk(1), *x3 = mk(3), *x2 = mk(2);
    x0->left = x1; x0->right = x3;
    x1->right = x2;
    CHECK(subtreeWithAllDeepest(x0) == x2, "expect node 2");

    used = 0;
    struct TreeNode *y1 = mk(1);
    CHECK(subtreeWithAllDeepest(y1) == y1, "expect root 1");

    puts("865. Smallest Subtree with all the Deepest Nodes: OK");
    return 0;
}