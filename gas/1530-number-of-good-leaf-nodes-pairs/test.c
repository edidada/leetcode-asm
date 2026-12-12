#include "leetcode.h"
#include "test_util.h"

int countPairs(struct TreeNode *root, int distance);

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
    struct TreeNode *a = mk(1, mk(2, NULL, mk(4, NULL, NULL)), mk(3, NULL, NULL));
    CHECK_EQ_INT(countPairs(a, 3), 1);

    struct TreeNode *b = mk(1, mk(2, mk(4, NULL, NULL), mk(5, NULL, NULL)),
                            mk(3, mk(6, NULL, NULL), mk(7, NULL, NULL)));
    CHECK_EQ_INT(countPairs(b, 3), 2);

    struct TreeNode *c = mk(1, mk(2, mk(4, NULL, NULL), mk(5, NULL, NULL)),
                            mk(3, mk(6, NULL, NULL), mk(7, NULL, NULL)));
    CHECK_EQ_INT(countPairs(c, 2), 2);

    struct TreeNode *d = mk(1, mk(2, NULL, NULL), mk(3, NULL, NULL));
    CHECK_EQ_INT(countPairs(d, 2), 1);

    struct TreeNode *e = mk(1, NULL, NULL);
    CHECK_EQ_INT(countPairs(e, 1), 0);

    puts("1530. Number of Good Leaf Nodes Pairs: OK");
    return 0;
}
