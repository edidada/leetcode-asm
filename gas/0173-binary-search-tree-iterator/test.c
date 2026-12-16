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
    /*        7
             / \
            3  15
              /  \
             9   20 */
    struct TreeNode *root = mk(7, mk(3, NULL, NULL),
                               mk(15, mk(9, NULL, NULL), mk(20, NULL, NULL)));
    BSTIterator *it = bstIteratorCreate(root);
    int exp[] = {3, 7, 9, 15, 20};
    int k = 0;
    while (bstIteratorHasNext(it)) {
        CHECK(k < 5);
        CHECK_EQ_INT(bstIteratorNext(it), exp[k]);
        k++;
    }
    CHECK_EQ_INT(k, 5);
    CHECK_EQ_INT(bstIteratorHasNext(it), 0);

    /* 单节点 */
    struct TreeNode *one = mk(42, NULL, NULL);
    BSTIterator *it2 = bstIteratorCreate(one);
    CHECK_EQ_INT(bstIteratorHasNext(it2), 1);
    CHECK_EQ_INT(bstIteratorNext(it2), 42);
    CHECK_EQ_INT(bstIteratorHasNext(it2), 0);

    /* 左斜链 */
    struct TreeNode *chain = mk(3, mk(2, mk(1, NULL, NULL), NULL), NULL);
    BSTIterator *it3 = bstIteratorCreate(chain);
    int ex3[] = {1, 2, 3};
    for (int i = 0; i < 3; i++) {
        CHECK_EQ_INT(bstIteratorHasNext(it3), 1);
        CHECK_EQ_INT(bstIteratorNext(it3), ex3[i]);
    }
    CHECK_EQ_INT(bstIteratorHasNext(it3), 0);

    puts("173. Binary Search Tree Iterator: OK");
    return 0;
}