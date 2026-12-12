#include <stdlib.h>
#include "leetcode.h"
#include "test_util.h"

struct TreeNode *buildTree(int *preorder, int preorderSize, int *inorder, int inorderSize);

static void pre(struct TreeNode *r, int *out, int *n)
{
    if (r == NULL) {
        return;
    }
    out[(*n)++] = r->val;
    pre(r->left, out, n);
    pre(r->right, out, n);
}

static void ino(struct TreeNode *r, int *out, int *n)
{
    if (r == NULL) {
        return;
    }
    ino(r->left, out, n);
    out[(*n)++] = r->val;
    ino(r->right, out, n);
}

static void check(int *preorder, int *inorder, int n)
{
    int *p = (int *)malloc(sizeof(int) * (size_t)(n > 0 ? n : 1));
    int *i = (int *)malloc(sizeof(int) * (size_t)(n > 0 ? n : 1));
    for (int k = 0; k < n; k++) {
        p[k] = preorder[k];
        i[k] = inorder[k];
    }
    struct TreeNode *root = buildTree(p, n, i, n);
    int out1[64];
    int n1 = 0;
    pre(root, out1, &n1);
    CHECK_EQ_INT(n1, n);
    for (int k = 0; k < n; k++) {
        CHECK_EQ_INT(out1[k], preorder[k]);
    }
    int out2[64];
    int n2 = 0;
    ino(root, out2, &n2);
    CHECK_EQ_INT(n2, n);
    for (int k = 0; k < n; k++) {
        CHECK_EQ_INT(out2[k], inorder[k]);
    }
    free(p);
    free(i);
}

int main(void)
{
    {
        int p[] = {3, 9, 20, 15, 7};
        int i[] = {9, 3, 15, 20, 7};
        check(p, i, 5);
    }
    {
        int p[] = {-1};
        int i[] = {-1};
        check(p, i, 1);
    }
    {
        int p[] = {1, 2, 3, 4};
        int i[] = {1, 2, 3, 4};
        check(p, i, 4);
    }
    {
        int p[] = {1, 2, 4, 5, 3, 6};
        int i[] = {4, 2, 5, 1, 6, 3};
        check(p, i, 6);
    }

    puts("105. Construct Binary Tree from Preorder and Inorder Traversal: OK");
    return 0;
}
