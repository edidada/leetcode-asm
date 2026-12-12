#include "leetcode.h"
#include "test_util.h"

void flatten(struct TreeNode *root);

static void check_chain(struct TreeNode *root, int *expect, int n)
{
    int i = 0;
    struct TreeNode *p = root;
    while (p != NULL) {
        CHECK(p->left == NULL);
        CHECK_EQ_INT(p->val, expect[i]);
        i++;
        p = p->right;
    }
    CHECK_EQ_INT(i, n);
}

int main(void)
{
    struct TreeNode a = {1, NULL, NULL};
    struct TreeNode b = {2, NULL, NULL};
    struct TreeNode c = {5, NULL, NULL};
    struct TreeNode d = {3, NULL, NULL};
    struct TreeNode e = {4, NULL, NULL};
    struct TreeNode f = {6, NULL, NULL};
    a.left = &b;
    a.right = &c;
    b.left = &d;
    b.right = &e;
    c.right = &f;

    int ex[] = {1, 2, 3, 4, 5, 6};
    flatten(&a);
    check_chain(&a, ex, 6);

    flatten(NULL);

    struct TreeNode s = {9, NULL, NULL};
    int s1[] = {9};
    flatten(&s);
    check_chain(&s, s1, 1);

    struct TreeNode x = {1, NULL, NULL};
    struct TreeNode y = {2, NULL, NULL};
    struct TreeNode z = {3, NULL, NULL};
    x.left = &y;
    y.left = &z;
    int l[] = {1, 2, 3};
    flatten(&x);
    check_chain(&x, l, 3);

    puts("114. Flatten Binary Tree to Linked List: OK");
    return 0;
}
