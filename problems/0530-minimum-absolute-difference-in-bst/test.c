#include "leetcode.h"
#include "test_util.h"

int getMinimumDifference(struct TreeNode *root);

int main(void)
{
    {
        struct TreeNode a = {4, NULL, NULL};
        struct TreeNode b = {2, NULL, NULL};
        struct TreeNode c = {6, NULL, NULL};
        struct TreeNode d = {1, NULL, NULL};
        struct TreeNode e = {3, NULL, NULL};
        b.left = &d;
        b.right = &e;
        a.left = &b;
        a.right = &c;
        CHECK_EQ_INT(getMinimumDifference(&a), 1);
    }
    {
        struct TreeNode a = {1, NULL, NULL};
        struct TreeNode b = {0, NULL, NULL};
        struct TreeNode c = {48, NULL, NULL};
        struct TreeNode d = {12, NULL, NULL};
        struct TreeNode e = {49, NULL, NULL};
        a.right = &c;
        c.left = &d;
        c.right = &e;
        a.left = &b;
        CHECK_EQ_INT(getMinimumDifference(&a), 1);
    }
    {
        struct TreeNode a = {1, NULL, NULL};
        struct TreeNode b = {3, NULL, NULL};
        struct TreeNode c = {2, NULL, NULL};
        a.right = &b;
        b.left = &c;
        CHECK_EQ_INT(getMinimumDifference(&a), 1);
    }

    puts("530. Minimum Absolute Difference in BST: OK");
    return 0;
}