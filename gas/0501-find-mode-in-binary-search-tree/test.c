#include "leetcode.h"
#include "test_util.h"

int *findMode(struct TreeNode *root, int *returnSize);

int main(void)
{
    {
        struct TreeNode a = {1, NULL, NULL};
        struct TreeNode b = {2, NULL, NULL};
        struct TreeNode c = {2, NULL, NULL};
        a.right = &b;
        b.left = &c;
        int n = 0;
        int *r = findMode(&a, &n);
        CHECK_EQ_INT(n, 1);
        int e1[] = {2}; CHECK_INT_ARRAY(r, e1, 1);
        free(r);
    }
    {
        struct TreeNode a = {0, NULL, NULL};
        int n = 0;
        int *r = findMode(&a, &n);
        CHECK_EQ_INT(n, 1);
        int e2[] = {0}; CHECK_INT_ARRAY(r, e2, 1);
        free(r);
    }
    {
        struct TreeNode a = {1, NULL, NULL};
        struct TreeNode b = {1, NULL, NULL};
        struct TreeNode c = {2, NULL, NULL};
        struct TreeNode d = {2, NULL, NULL};
        a.right = &c;
        c.left = &b;
        c.right = &d;
        int n = 0;
        int *r = findMode(&a, &n);
        CHECK_EQ_INT(n, 2);
        int e3[] = {1, 2}; CHECK_INT_ARRAY(r, e3, 2);
        free(r);
    }

    puts("501. Find Mode in Binary Search Tree: OK");
    return 0;
}