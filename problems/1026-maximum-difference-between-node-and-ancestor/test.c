#include "test_util.h"

struct TreeNode {
    int val;
    struct TreeNode *left;
    struct TreeNode *right;
};

int maxAncestorDiff(struct TreeNode *root);

static struct TreeNode mk(int v)
{
    struct TreeNode t;
    t.val = v;
    t.left = NULL;
    t.right = NULL;
    return t;
}

int main(void)
{
    struct TreeNode t[8];
    int v[8] = {8, 3, 10, 1, 6, 14, 4, 7};
    for (int i = 0; i < 8; ++i)
        t[i] = mk(v[i]);
    struct TreeNode n13 = mk(13);
    t[0].left = &t[1];
    t[0].right = &t[2];
    t[1].left = &t[3];
    t[1].right = &t[4];
    t[4].left = &t[6];
    t[4].right = &t[7];
    t[2].right = &t[5];
    t[5].left = &n13;
    CHECK_EQ_INT(maxAncestorDiff(&t[0]), 7);

    struct TreeNode u[4];
    u[0] = mk(1);
    u[1] = mk(2);
    u[2] = mk(0);
    u[3] = mk(3);
    u[0].right = &u[1];
    u[1].right = &u[2];
    u[2].right = &u[3];
    CHECK_EQ_INT(maxAncestorDiff(&u[0]), 3);

    struct TreeNode w = mk(5);
    CHECK_EQ_INT(maxAncestorDiff(&w), 0);
    puts("1026. Maximum Difference Between Node and Ancestor: OK");
    return 0;
}