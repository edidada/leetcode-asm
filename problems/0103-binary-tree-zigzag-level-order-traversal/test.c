#include "leetcode.h"
#include "test_util.h"

int **zigzagLevelOrder(struct TreeNode *root, int *returnSize, int **returnColumnSizes);

static void check(int **got, int n, int *cols, int **expect, int *ecols, int en)
{
    CHECK_EQ_INT(n, en);
    for (int i = 0; i < en; i++) {
        CHECK_EQ_INT(cols[i], ecols[i]);
        CHECK_INT_ARRAY(got[i], expect[i], ecols[i]);
    }
}

int main(void)
{
    struct TreeNode n3 = {3, NULL, NULL};
    struct TreeNode n9 = {9, NULL, NULL};
    struct TreeNode n20 = {20, NULL, NULL};
    struct TreeNode n15 = {15, NULL, NULL};
    struct TreeNode n7 = {7, NULL, NULL};
    n3.left = &n9;
    n3.right = &n20;
    n20.left = &n15;
    n20.right = &n7;

    int r0[] = {3};
    int r1[] = {20, 9};
    int r2[] = {15, 7};
    int *e[] = {r0, r1, r2};
    int c[] = {1, 2, 2};

    int n = -1;
    int *cols = NULL;
    int **got = zigzagLevelOrder(&n3, &n, &cols);
    check(got, n, cols, e, c, 3);

    got = zigzagLevelOrder(NULL, &n, &cols);
    CHECK_EQ_INT(n, 0);

    struct TreeNode a = {1, NULL, NULL};
    struct TreeNode b = {2, NULL, NULL};
    struct TreeNode d = {3, NULL, NULL};
    struct TreeNode f = {4, NULL, NULL};
    struct TreeNode h = {5, NULL, NULL};
    a.left = &b;
    a.right = &d;
    b.left = &f;
    d.right = &h;
    int q0[] = {1};
    int q1[] = {3, 2};
    int q2[] = {4, 5};
    int *e3[] = {q0, q1, q2};
    int c3[] = {1, 2, 2};
    got = zigzagLevelOrder(&a, &n, &cols);
    check(got, n, cols, e3, c3, 3);

    puts("103. Binary Tree Zigzag Level Order Traversal: OK");
    return 0;
}
