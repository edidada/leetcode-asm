#include "leetcode.h"
#include "test_util.h"

int diameterOfBinaryTree(struct TreeNode *root);

int main(void)
{
    {
        struct TreeNode a = {1, NULL, NULL};
        struct TreeNode b = {2, NULL, NULL};
        struct TreeNode c = {3, NULL, NULL};
        struct TreeNode d = {4, NULL, NULL};
        struct TreeNode e = {5, NULL, NULL};
        b.left = &d;
        b.right = &e;
        a.left = &b;
        a.right = &c;
        CHECK_EQ_INT(diameterOfBinaryTree(&a), 3);
    }
    {
        struct TreeNode a = {1, NULL, NULL};
        struct TreeNode b = {2, NULL, NULL};
        a.left = &b;
        CHECK_EQ_INT(diameterOfBinaryTree(&a), 1);
    }
    {
        struct TreeNode a = {1, NULL, NULL};
        CHECK_EQ_INT(diameterOfBinaryTree(&a), 0);
    }

    puts("543. Diameter of Binary Tree: OK");
    return 0;
}