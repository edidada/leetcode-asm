#include "leetcode.h"
#include "test_util.h"

int findBottomLeftValue(struct TreeNode *root);

int main(void)
{
    {
        struct TreeNode a = {2, NULL, NULL};
        struct TreeNode b = {1, NULL, NULL};
        struct TreeNode c = {3, NULL, NULL};
        a.left = &b;
        a.right = &c;
        CHECK_EQ_INT(findBottomLeftValue(&a), 1);
    }
    {
        struct TreeNode a = {1, NULL, NULL};
        struct TreeNode b = {2, NULL, NULL};
        struct TreeNode c = {3, NULL, NULL};
        struct TreeNode d = {4, NULL, NULL};
        struct TreeNode e = {5, NULL, NULL};
        struct TreeNode f = {6, NULL, NULL};
        struct TreeNode g = {7, NULL, NULL};
        b.left = &d;
        b.right = &e;
        c.left = &f;
        c.right = &g;
        a.left = &b;
        a.right = &c;
        CHECK_EQ_INT(findBottomLeftValue(&a), 7);
    }
    {
        struct TreeNode a = {0, NULL, NULL};
        CHECK_EQ_INT(findBottomLeftValue(&a), 0);
    }

    puts("513. Find Bottom Left Tree Value: OK");
    return 0;
}