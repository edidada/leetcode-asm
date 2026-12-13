#include "leetcode.h"
#include "test_util.h"

int isCompleteTree(struct TreeNode *root);

int main(void)
{
    struct TreeNode a4 = {4, NULL, NULL};
    struct TreeNode a5 = {5, NULL, NULL};
    struct TreeNode a6 = {6, NULL, NULL};
    struct TreeNode a7 = {7, NULL, NULL};
    struct TreeNode a2 = {2, &a4, &a5};
    struct TreeNode a3 = {3, &a6, &a7};
    struct TreeNode a1 = {1, &a2, &a3};
    CHECK(isCompleteTree(&a1) != 0);

    struct TreeNode b4 = {4, NULL, NULL};
    struct TreeNode b5 = {5, NULL, NULL};
    struct TreeNode b7 = {7, NULL, NULL};
    struct TreeNode b2 = {2, &b4, &b5};
    struct TreeNode b3 = {3, NULL, &b7};
    struct TreeNode b1 = {1, &b2, &b3};
    CHECK(isCompleteTree(&b1) == 0);

    struct TreeNode c3 = {3, NULL, NULL};
    struct TreeNode c2 = {2, NULL, NULL};
    struct TreeNode c1 = {1, &c2, &c3};
    CHECK(isCompleteTree(&c1) != 0);

    struct TreeNode d2 = {2, NULL, NULL};
    struct TreeNode d1 = {1, NULL, &d2};
    CHECK(isCompleteTree(&d1) != 0);

    struct TreeNode e1 = {1, NULL, NULL};
    CHECK(isCompleteTree(&e1) != 0);

    puts("958. Check Completeness of a Binary Tree: OK");
    return 0;
}
