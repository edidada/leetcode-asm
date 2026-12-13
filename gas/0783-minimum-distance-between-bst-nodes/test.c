#include "leetcode.h"
#include "test_util.h"

int minDiffInBST(struct TreeNode *root);

int main(void)
{
    struct TreeNode a1 = {1, NULL, NULL};
    struct TreeNode a3 = {3, NULL, NULL};
    struct TreeNode a2 = {2, &a1, &a3};
    struct TreeNode a6 = {6, NULL, NULL};
    struct TreeNode a4 = {4, &a2, &a6};
    CHECK_EQ_INT(minDiffInBST(&a4), 1);

    struct TreeNode b3 = {3, NULL, NULL};
    struct TreeNode b6 = {6, NULL, NULL};
    struct TreeNode b5 = {5, &b3, &b6};
    CHECK_EQ_INT(minDiffInBST(&b5), 1);

    struct TreeNode c0 = {0, NULL, NULL};
    CHECK_EQ_INT(minDiffInBST(&c0), 0x7fffffff);

    struct TreeNode d1 = {1, NULL, NULL};
    struct TreeNode d5 = {5, NULL, NULL};
    struct TreeNode d4 = {4, &d1, &d5};
    struct TreeNode d7 = {7, NULL, NULL};
    struct TreeNode d6 = {6, &d4, &d7};
    CHECK_EQ_INT(minDiffInBST(&d6), 1);

    puts("783. Minimum Distance Between BST Nodes: OK");
    return 0;
}
