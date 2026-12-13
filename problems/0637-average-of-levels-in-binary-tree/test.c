#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include "leetcode.h"
#include "test_util.h"

double *averageOfLevels(struct TreeNode *root, int *returnSize);

static struct TreeNode *mk(int v)
{
    struct TreeNode *n = (struct TreeNode *)calloc(1, sizeof(*n));
    n->val = v;
    return n;
}

int main(void)
{
    struct TreeNode *r = mk(3);
    r->left = mk(9);
    r->right = mk(20);
    r->right->left = mk(15);
    r->right->right = mk(7);
    int n = -1;
    double *a = averageOfLevels(r, &n);
    CHECK_EQ_INT(n, 3);
    CHECK(fabs(a[0] - 3.0) < 1e-9);
    CHECK(fabs(a[1] - 14.5) < 1e-9);
    CHECK(fabs(a[2] - 11.0) < 1e-9);

    struct TreeNode *s = mk(5);
    int m = -1;
    double *b = averageOfLevels(s, &m);
    CHECK_EQ_INT(m, 1);
    CHECK(fabs(b[0] - 5.0) < 1e-9);
    puts("637. Average of Levels in Binary Tree: OK");
    return 0;
}