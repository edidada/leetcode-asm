#include <stdio.h>
#include <stdlib.h>
#include "leetcode.h"
#include "test_util.h"

static struct TreeNode *mk(int v, struct TreeNode *l, struct TreeNode *r)
{
    struct TreeNode *n = malloc(sizeof(struct TreeNode));
    n->val = v;
    n->left = l;
    n->right = r;
    return n;
}

int main(void)
{
    /*        4
             / \
            1   6   */
    struct TreeNode *root = mk(4, mk(1, NULL, NULL), mk(6, NULL, NULL));
    struct TreeNode *out = bstToGst(root);
    CHECK_EQ_INT(out->val, 10);          /* 4 + 6 */
    CHECK_EQ_INT(out->left->val, 11);    /* 1 + 4 + 6 */
    CHECK_EQ_INT(out->right->val, 6);

    /*       3
            / \
           1   7  */
    struct TreeNode *r2 = mk(3, mk(1, NULL, NULL), mk(7, NULL, NULL));
    bstToGst(r2);
    CHECK_EQ_INT(r2->val, 10);
    CHECK_EQ_INT(r2->left->val, 11);
    CHECK_EQ_INT(r2->right->val, 7);

    struct TreeNode *s = mk(5, NULL, NULL);
    bstToGst(s);
    CHECK_EQ_INT(s->val, 5);

    puts("1038. Binary Search Tree to Greater Sum Tree: OK");
    return 0;
}
