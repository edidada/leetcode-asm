#include <stdio.h>
#include <stdlib.h>
#include "leetcode.h"
#include "test_util.h"

struct TreeNode *addOneRow(struct TreeNode *root, int val, int depth);

static struct TreeNode *mk(int v)
{
    struct TreeNode *n = (struct TreeNode *)calloc(1, sizeof(*n));
    n->val = v;
    return n;
}

int main(void)
{
    struct TreeNode *r = mk(4);
    r->left = mk(2);
    r->right = mk(6);
    r->left->left = mk(3);
    r->left->right = mk(1);
    r->right->left = mk(5);

    struct TreeNode *g = addOneRow(r, 1, 2);
    CHECK_EQ_INT(g->val, 4);
    CHECK_EQ_INT(g->left->val, 1);
    CHECK_EQ_INT(g->left->left->val, 2);
    CHECK_EQ_INT(g->left->right == NULL, 1);
    CHECK_EQ_INT(g->right->val, 1);
    CHECK_EQ_INT(g->right->left == NULL, 1);
    CHECK_EQ_INT(g->right->right->val, 6);
    CHECK_EQ_INT(g->left->left->left->val, 3);

    struct TreeNode *s = mk(7);
    struct TreeNode *g2 = addOneRow(s, 9, 1);
    CHECK_EQ_INT(g2->val, 9);
    CHECK_EQ_INT(g2->left->val, 7);
    CHECK_EQ_INT(g2->right == NULL, 1);
    puts("623. Add One Row to Tree: OK");
    return 0;
}