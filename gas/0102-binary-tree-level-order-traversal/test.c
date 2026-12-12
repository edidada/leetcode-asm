#include "leetcode.h"
#include "test_util.h"

int **levelOrder(struct TreeNode *root, int *returnSize, int **returnColumnSizes);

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
    int r1[] = {9, 20};
    int r2[] = {15, 7};
    int *e[] = {r0, r1, r2};
    int c[] = {1, 2, 2};

    int n = -1;
    int *cols = NULL;
    int **got = levelOrder(&n3, &n, &cols);
    check(got, n, cols, e, c, 3);

    got = levelOrder(NULL, &n, &cols);
    CHECK_EQ_INT(n, 0);

    struct TreeNode s = {42, NULL, NULL};
    int s0[] = {42};
    int *e2[] = {s0};
    int c2[] = {1};
    got = levelOrder(&s, &n, &cols);
    check(got, n, cols, e2, c2, 1);

    struct TreeNode a = {1, NULL, NULL};
    struct TreeNode b = {2, NULL, NULL};
    struct TreeNode d = {3, NULL, NULL};
    struct TreeNode f = {4, NULL, NULL};
    a.left = &b;
    b.left = &d;
    d.left = &f;
    int q0[] = {1};
    int q1[] = {2};
    int q2[] = {3};
    int q3[] = {4};
    int *e3[] = {q0, q1, q2, q3};
    int c3[] = {1, 1, 1, 1};
    got = levelOrder(&a, &n, &cols);
    check(got, n, cols, e3, c3, 4);

    puts("102. Binary Tree Level Order Traversal: OK");
    return 0;
}
