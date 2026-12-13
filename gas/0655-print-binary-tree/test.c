#include <stdio.h>
#include <string.h>
#include "leetcode.h"
#include "test_util.h"

static struct TreeNode *mk(struct TreeNode *n, int val, struct TreeNode *l, struct TreeNode *r) {
    n->val = val;
    n->left = l;
    n->right = r;
    return n;
}

int main(void) {
    static struct TreeNode p[8];
    {
        struct TreeNode *n4 = mk(&p[0], 4, 0, 0);
        struct TreeNode *n2 = mk(&p[1], 2, 0, n4);
        struct TreeNode *n3 = mk(&p[2], 3, 0, 0);
        struct TreeNode *n1 = mk(&p[3], 1, n2, n3);
        int rows = 0, *cols = 0;
        char ***g = printTree(n1, &rows, &cols);
        CHECK_EQ_INT(rows, 3);
        for (int i = 0; i < 3; i++) CHECK_EQ_INT(cols[i], 7);
        CHECK_STR_EQ(g[0][3], "1");
        CHECK_STR_EQ(g[1][1], "2");
        CHECK_STR_EQ(g[1][5], "3");
        CHECK_STR_EQ(g[2][2], "4");
        CHECK_STR_EQ(g[0][0], "");
        CHECK_STR_EQ(g[0][6], "");
        CHECK_STR_EQ(g[2][0], "");
        CHECK_STR_EQ(g[1][3], "");
        CHECK_STR_EQ(g[2][6], "");
    }
    {
        struct TreeNode *n1 = mk(&p[0], 1, 0, 0);
        int rows = 0, *cols = 0;
        char ***g = printTree(n1, &rows, &cols);
        CHECK_EQ_INT(rows, 1);
        CHECK_EQ_INT(cols[0], 1);
        CHECK_STR_EQ(g[0][0], "1");
    }
    {
        struct TreeNode *n2 = mk(&p[0], -7, 0, 0);
        struct TreeNode *n1 = mk(&p[1], 1, n2, 0);
        int rows = 0, *cols = 0;
        char ***g = printTree(n1, &rows, &cols);
        CHECK_EQ_INT(rows, 2);
        CHECK_EQ_INT(cols[0], 3);
        CHECK_STR_EQ(g[0][1], "1");
        CHECK_STR_EQ(g[1][0], "-7");
        CHECK_STR_EQ(g[1][2], "");
    }
    puts("655. Print Binary Tree: OK");
    return 0;
}