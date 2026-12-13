#include "leetcode.h"
#include "test_util.h"

int findTilt(struct TreeNode *root);

int main(void)
{
    {
        struct TreeNode a = {1, NULL, NULL};
        struct TreeNode b = {2, NULL, NULL};
        struct TreeNode c = {3, NULL, NULL};
        a.left = &b;
        a.right = &c;
        CHECK_EQ_INT(findTilt(&a), 1);
    }
    {
        struct TreeNode a = {4, NULL, NULL};
        struct TreeNode b = {2, NULL, NULL};
        struct TreeNode c = {9, NULL, NULL};
        struct TreeNode d = {3, NULL, NULL};
        struct TreeNode e = {5, NULL, NULL};
        struct TreeNode f = {7, NULL, NULL};
        b.left = &d;
        b.right = &e;
        c.right = &f;
        a.left = &b;
        a.right = &c;
        CHECK_EQ_INT(findTilt(&a), 15);
    }
    {
        struct TreeNode a = {21, NULL, NULL};
        struct TreeNode b = {7, NULL, NULL};
        struct TreeNode c = {14, NULL, NULL};
        struct TreeNode d = {1, NULL, NULL};
        struct TreeNode e = {1, NULL, NULL};
        struct TreeNode f = {2, NULL, NULL};
        struct TreeNode g = {2, NULL, NULL};
        struct TreeNode h = {3, NULL, NULL};
        struct TreeNode i = {3, NULL, NULL};
        b.left = &d;
        b.right = &e;
        c.left = &f;
        c.right = &g;
        d.left = &h;
        d.right = &i;
        a.left = &b;
        a.right = &c;
        CHECK_EQ_INT(findTilt(&a), 9);
    }

    puts("563. Binary Tree Tilt: OK");
    return 0;
}