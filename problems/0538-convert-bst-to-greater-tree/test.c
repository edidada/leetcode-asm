#include "leetcode.h"
#include "test_util.h"

struct TreeNode *convertBST(struct TreeNode *root);

int main(void)
{
    {
        struct TreeNode a = {4, NULL, NULL};
        struct TreeNode b = {1, NULL, NULL};
        struct TreeNode c = {6, NULL, NULL};
        struct TreeNode d = {0, NULL, NULL};
        struct TreeNode e = {2, NULL, NULL};
        struct TreeNode f = {5, NULL, NULL};
        struct TreeNode g = {7, NULL, NULL};
        struct TreeNode h = {3, NULL, NULL};
        struct TreeNode i = {8, NULL, NULL};
        b.left = &d;
        b.right = &e;
        e.right = &h;
        c.left = &f;
        c.right = &g;
        g.right = &i;
        a.left = &b;
        a.right = &c;
        struct TreeNode *r = convertBST(&a);
        CHECK_EQ_INT(r->val, 30);
        CHECK_EQ_INT(b.val, 36);
        CHECK_EQ_INT(d.val, 36);
        CHECK_EQ_INT(e.val, 35);
        CHECK_EQ_INT(h.val, 33);
        CHECK_EQ_INT(c.val, 21);
        CHECK_EQ_INT(f.val, 26);
        CHECK_EQ_INT(g.val, 15);
        CHECK_EQ_INT(i.val, 8);
    }
    {
        struct TreeNode a = {0, NULL, NULL};
        struct TreeNode b = {1, NULL, NULL};
        a.right = &b;
        convertBST(&a);
        CHECK_EQ_INT(a.val, 1);
        CHECK_EQ_INT(b.val, 1);
    }

    puts("538. Convert BST to Greater Tree: OK");
    return 0;
}