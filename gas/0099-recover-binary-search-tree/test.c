#include "leetcode.h"
#include "test_util.h"

void recoverTree(struct TreeNode *root);

static void walk(struct TreeNode *r, int *out, int *n)
{
    if (r == NULL) {
        return;
    }
    walk(r->left, out, n);
    out[(*n)++] = r->val;
    walk(r->right, out, n);
}

static void check_tree(struct TreeNode *root, int expect)
{
    int vals[64];
    int n = 0;
    walk(root, vals, &n);
    CHECK_EQ_INT(n, expect);
    for (int i = 1; i < n; i++) {
        CHECK(vals[i - 1] < vals[i]);
    }
}

int main(void)
{
    {
        struct TreeNode a = {1, NULL, NULL};
        struct TreeNode b = {3, NULL, NULL};
        struct TreeNode c = {2, NULL, NULL};
        a.left = &b;
        b.right = &c;
        recoverTree(&a);
        check_tree(&a, 3);
    }
    {
        struct TreeNode a = {3, NULL, NULL};
        struct TreeNode b = {1, NULL, NULL};
        struct TreeNode c = {4, NULL, NULL};
        struct TreeNode d = {2, NULL, NULL};
        a.left = &b;
        a.right = &c;
        c.left = &d;
        recoverTree(&a);
        check_tree(&a, 4);
    }
    {
        struct TreeNode a = {1, NULL, NULL};
        struct TreeNode b = {2, NULL, NULL};
        a.left = &b;
        recoverTree(&a);
        check_tree(&a, 2);
    }
    {
        struct TreeNode a = {2, NULL, NULL};
        recoverTree(&a);
        check_tree(&a, 1);
    }

    puts("99. Recover Binary Search Tree: OK");
    return 0;
}
