#include <stdlib.h>
#include "leetcode.h"
#include "test_util.h"

struct TreeNode *buildTreeInPost(int *inorder, int inorderSize, int *postorder, int postorderSize);

static void post(struct TreeNode *r, int *out, int *n)
{
    if (r == NULL) {
        return;
    }
    post(r->left, out, n);
    post(r->right, out, n);
    out[(*n)++] = r->val;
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

static void check(int *inorder, int *postorder, int n)
{
    int *i = (int *)malloc(sizeof(int) * (size_t)(n > 0 ? n : 1));
    int *p = (int *)malloc(sizeof(int) * (size_t)(n > 0 ? n : 1));
    for (int k = 0; k < n; k++) {
        i[k] = inorder[k];
        p[k] = postorder[k];
    }
    struct TreeNode *root = buildTreeInPost(i, n, p, n);
    int out1[64];
    int n1 = 0;
    post(root, out1, &n1);
    CHECK_EQ_INT(n1, n);
    for (int k = 0; k < n; k++) {
        CHECK_EQ_INT(out1[k], postorder[k]);
    }
    int out2[64];
    int n2 = 0;
    ino(root, out2, &n2);
    CHECK_EQ_INT(n2, n);
    for (int k = 0; k < n; k++) {
        CHECK_EQ_INT(out2[k], inorder[k]);
    }
    free(i);
    free(p);
}

int main(void)
{
    {
        int i[] = {9, 3, 15, 20, 7};
        int p[] = {9, 15, 7, 20, 3};
        check(i, p, 5);
    }
    {
        int i[] = {-1};
        int p[] = {-1};
        check(i, p, 1);
    }
    {
        int i[] = {1, 4, 5, 2, 6, 3};
        int p[] = {4, 5, 2, 6, 3, 1};
        check(i, p, 6);
    }

    puts("106. Construct Binary Tree from Inorder and Postorder Traversal: OK");
    return 0;
}
