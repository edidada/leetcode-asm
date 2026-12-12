#include "leetcode.h"
#include "test_util.h"

int **pathSum(struct TreeNode *root, int targetSum, int *returnSize, int **returnColumnSizes);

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
    struct TreeNode a = {5, NULL, NULL};
    struct TreeNode b = {4, NULL, NULL};
    struct TreeNode c = {8, NULL, NULL};
    struct TreeNode d = {11, NULL, NULL};
    struct TreeNode e = {13, NULL, NULL};
    struct TreeNode f = {4, NULL, NULL};
    struct TreeNode g = {7, NULL, NULL};
    struct TreeNode h = {2, NULL, NULL};
    struct TreeNode i = {5, NULL, NULL};
    struct TreeNode j = {1, NULL, NULL};
    a.left = &b;
    a.right = &c;
    b.left = &d;
    d.left = &g;
    d.right = &h;
    c.left = &e;
    c.right = &f;
    f.left = &j;
    f.right = &i;

    int r0[] = {5, 4, 11, 2};
    int r1[] = {5, 8, 4, 5};
    int *ex[] = {r0, r1};
    int ec[] = {4, 4};

    int n = -1;
    int *cols = NULL;
    int **got = pathSum(&a, 22, &n, &cols);
    check(got, n, cols, ex, ec, 2);

    got = pathSum(&a, 1, &n, &cols);
    CHECK_EQ_INT(n, 0);

    got = pathSum(NULL, 0, &n, &cols);
    CHECK_EQ_INT(n, 0);

    struct TreeNode s = {1, NULL, NULL};
    int s0[] = {1};
    int *e2[] = {s0};
    int c2[] = {1};
    got = pathSum(&s, 1, &n, &cols);
    check(got, n, cols, e2, c2, 1);

    struct TreeNode x = {-2, NULL, NULL};
    struct TreeNode y = {-3, NULL, NULL};
    x.left = &y;
    int q0[] = {-2, -3};
    int *e3[] = {q0};
    int c3[] = {2};
    got = pathSum(&x, -5, &n, &cols);
    check(got, n, cols, e3, c3, 1);

    puts("113. Path Sum II: OK");
    return 0;
}
