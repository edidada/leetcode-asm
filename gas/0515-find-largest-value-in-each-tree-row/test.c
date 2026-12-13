#include "leetcode.h"
#include "test_util.h"

int *largestValues(struct TreeNode *root, int *returnSize);

int main(void)
{
    {
        struct TreeNode a = {1, NULL, NULL};
        struct TreeNode b = {3, NULL, NULL};
        struct TreeNode c = {2, NULL, NULL};
        struct TreeNode d = {5, NULL, NULL};
        struct TreeNode e = {3, NULL, NULL};
        struct TreeNode f = {9, NULL, NULL};
        b.left = &d;
        b.right = &e;
        c.right = &f;
        a.left = &b;
        a.right = &c;
        int n = 0;
        int *r = largestValues(&a, &n);
        CHECK_EQ_INT(n, 3);
        int expect[] = {1, 3, 9}; CHECK_INT_ARRAY(r, expect, 3);
        free(r);
    }
    {
        struct TreeNode a = {1, NULL, NULL};
        struct TreeNode b = {2, NULL, NULL};
        struct TreeNode c = {3, NULL, NULL};
        a.left = &b;
        a.right = &c;
        int n = 0;
        int *r = largestValues(&a, &n);
        CHECK_EQ_INT(n, 2);
        int expect[] = {1, 3}; CHECK_INT_ARRAY(r, expect, 2);
        free(r);
    }
    {
        int n = 0;
        int *r = largestValues(NULL, &n);
        CHECK_EQ_INT(n, 0);
        free(r);
    }

    puts("515. Find Largest Value in Each Tree Row: OK");
    return 0;
}