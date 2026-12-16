#include <stdio.h>
#include <stdlib.h>
#include <string.h>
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

static int same(struct TreeNode *a, struct TreeNode *b)
{
    if (!a && !b)
        return 1;
    if (!a || !b)
        return 0;
    return a->val == b->val && same(a->left, b->left) && same(a->right, b->right);
}

int main(void)
{
    struct TreeNode *root = mk(1, mk(2, NULL, NULL),
                               mk(3, mk(4, NULL, NULL), mk(5, NULL, NULL)));
    char *s = serialize(root);
    CHECK(s != NULL);
    struct TreeNode *back = deserialize(s);
    CHECK_EQ_INT(same(root, back), 1);

    char *s2 = serialize(root);
    CHECK_EQ_INT(strcmp(s, s2), 0);

    struct TreeNode *one = mk(42, NULL, NULL);
    struct TreeNode *b1 = deserialize(serialize(one));
    CHECK_EQ_INT(same(one, b1), 1);

    /* 负值 */
    struct TreeNode *neg = mk(-1000, mk(-7, NULL, NULL), NULL);
    struct TreeNode *b2 = deserialize(serialize(neg));
    CHECK_EQ_INT(same(neg, b2), 1);

    /* 左斜链 */
    struct TreeNode *chain = mk(5, mk(4, mk(3, mk(2, mk(1, NULL, NULL), NULL), NULL), NULL), NULL);
    struct TreeNode *b3 = deserialize(serialize(chain));
    CHECK_EQ_INT(same(chain, b3), 1);

    puts("297. Serialize and Deserialize Binary Tree: OK");
    return 0;
}