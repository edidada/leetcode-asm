#include <stdlib.h>
#include "leetcode.h"
#include "test_util.h"

struct TreeNode *sortedListToBST(struct ListNode *head);

static void ino(struct TreeNode *r, int *out, int *n)
{
    if (r == NULL) {
        return;
    }
    ino(r->left, out, n);
    out[(*n)++] = r->val;
    ino(r->right, out, n);
}

static int height(struct TreeNode *r)
{
    if (r == NULL) {
        return 0;
    }
    int a = height(r->left);
    int b = height(r->right);
    return (a > b ? a : b) + 1;
}

static void check(int *vals, int n)
{
    struct ListNode nodes[16];
    for (int i = 0; i < n; i++) {
        nodes[i].val = vals[i];
        nodes[i].next = (i + 1 < n) ? &nodes[i + 1] : NULL;
    }
    struct TreeNode *root = sortedListToBST(n > 0 ? &nodes[0] : NULL);
    int out[16];
    int c = 0;
    ino(root, out, &c);
    CHECK_EQ_INT(c, n);
    for (int i = 0; i < n; i++) {
        CHECK_EQ_INT(out[i], vals[i]);
    }
    int hl = height(root->left);
    int hr = height(root->right);
    int d = hl - hr;
    CHECK(d >= -1 && d <= 1);
}

int main(void)
{
    {
        int v[] = {-10, -3, 0, 5, 9};
        check(v, 5);
    }
    {
        int v[] = {1, 3};
        check(v, 2);
    }
    {
        int v[] = {7};
        check(v, 1);
    }
    {
        int v[7] = {1, 2, 3, 4, 5, 6, 7};
        check(v, 7);
    }
    {
        int v[15] = {0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14};
        check(v, 15);
    }

    puts("109. Convert Sorted List to Binary Search Tree: OK");
    return 0;
}
