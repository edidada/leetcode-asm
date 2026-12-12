#include "leetcode.h"
#include "test_util.h"

int **levelOrderBottom(struct TreeNode *root, int *returnSize, int **returnColumnSizes);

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

    int r0[] = {15, 7};
    int r1[] = {9, 20};
    int r2[] = {3};
    int *e[] = {r0, r1, r2};
    int c[] = {2, 2, 1};

    int n = -1;
    int *cols = NULL;
    int **got = levelOrderBottom(&n3, &n, &cols);
    check(got, n, cols, e, c, 3);

    got = levelOrderBottom(NULL, &n, &cols);
    CHECK_EQ_INT(n, 0);

    struct TreeNode s = {1, NULL, NULL};
    int s0[] = {1};
    int *e2[] = {s0};
    int c2[] = {1};
    got = levelOrderBottom(&s, &n, &cols);
    check(got, n, cols, e2, c2, 1);

    puts("107. Binary Tree Level Order Traversal II: OK");
    return 0;
}
