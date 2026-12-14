#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

static int bad;

static int walk(struct TreeNode *r, int *full)
{
    if (!r)
        return 0;
    int l = (r->left != NULL), rr = (r->right != NULL);
    if (l != rr)
        *full = 0;
    return 1 + walk(r->left, full) + walk(r->right, full);
}


int main(void)
{
    int rs = 0;
    struct TreeNode **t7 = allPossibleFBT(7, &rs);
    CHECK_EQ_INT(rs, 5);
    for (int i = 0; i < rs; i++) {
        int full = 1;
        int nodes = walk(t7[i], &full);
        CHECK_EQ_INT(nodes, 7);
        CHECK_EQ_INT(full, 1);
        CHECK_EQ_INT(t7[i]->val, 0);
    }

    struct TreeNode **t1 = allPossibleFBT(1, &rs);
    CHECK_EQ_INT(rs, 1);
    CHECK_EQ_INT(t1[0]->val, 0);
    CHECK_EQ_INT(t1[0]->left == NULL && t1[0]->right == NULL, 1);

    allPossibleFBT(2, &rs);
    CHECK_EQ_INT(rs, 0);
    allPossibleFBT(4, &rs);
    CHECK_EQ_INT(rs, 0);

    struct TreeNode **t9 = allPossibleFBT(9, &rs);
    CHECK_EQ_INT(rs, 14);
    for (int i = 0; i < rs; i++) {
        int full = 1;
        CHECK_EQ_INT(walk(t9[i], &full), 9);
        CHECK_EQ_INT(full, 1);
    }

    puts("894. All Possible Full Binary Trees: OK");
    return 0;
}
