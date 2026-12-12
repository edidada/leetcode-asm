#include "test_util.h"

struct TreeNode {
    int val;
    struct TreeNode *left;
    struct TreeNode *right;
};

char *smallestFromLeaf(struct TreeNode *root);

static struct TreeNode n(int v)
{
    struct TreeNode t;
    t.val = v;
    t.left = NULL;
    t.right = NULL;
    return t;
}

int main(void)
{
    struct TreeNode t[7];
    t[0] = n(0);
    t[1] = n(1);
    t[2] = n(2);
    t[3] = n(3);
    t[4] = n(4);
    t[5] = n(3);
    t[6] = n(4);
    t[0].left = &t[1];
    t[0].right = &t[2];
    t[1].left = &t[3];
    t[1].right = &t[4];
    t[2].left = &t[5];
    t[2].right = &t[6];
    CHECK_STR_EQ(smallestFromLeaf(&t[0]), "dba");

    struct TreeNode u[7];
    u[0] = n(25);
    u[1] = n(1);
    u[2] = n(3);
    u[3] = n(1);
    u[4] = n(3);
    u[5] = n(0);
    u[6] = n(2);
    u[0].left = &u[1];
    u[0].right = &u[2];
    u[1].left = &u[3];
    u[1].right = &u[4];
    u[2].left = &u[5];
    u[2].right = &u[6];
    CHECK_STR_EQ(smallestFromLeaf(&u[0]), "adz");

    struct TreeNode v = n(0);
    CHECK_STR_EQ(smallestFromLeaf(&v), "a");
    puts("988. Smallest String Starting From Leaf: OK");
    return 0;
}