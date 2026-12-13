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
    struct TreeNode *r1 = mk(1);
    r1->left = mk(2);
    r1->right = mk(3);
    r1->left->left = mk(4);
    CHECK_STR_EQ(tree2str(r1), "1(2(4))(3)");

    used = 0;
    struct TreeNode *r2 = mk(1);
    r2->left = mk(2);
    r2->right = mk(3);
    r2->left->right = mk(4);
    CHECK_STR_EQ(tree2str(r2), "1(2()(4))(3)");

    used = 0;
    CHECK_STR_EQ(tree2str(NULL), "");

    used = 0;
    struct TreeNode *r3 = mk(7);
    CHECK_STR_EQ(tree2str(r3), "7");

    used = 0;
    struct TreeNode *r4 = mk(-1);
    r4->left = mk(-2);
    CHECK_STR_EQ(tree2str(r4), "-1(-2)");

    puts("606. Construct String from Binary Tree: OK");
    return 0;
}
