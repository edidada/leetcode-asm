#include <stdbool.h>
#include "leetcode.h"
#include "test_util.h"

bool isBalanced(struct TreeNode *root);

int main(void)
{
    CHECK(isBalanced(NULL));

    struct TreeNode n1 = {1, NULL, NULL};
    CHECK(isBalanced(&n1));

    struct TreeNode a3 = {3, NULL, NULL};
    struct TreeNode a9 = {9, NULL, NULL};
    struct TreeNode a20 = {20, NULL, NULL};
    struct TreeNode a15 = {15, NULL, NULL};
    struct TreeNode a7 = {7, NULL, NULL};
    a20.left = &a15;
    a20.right = &a7;
    a3.left = &a9;
    a3.right = &a20;
    CHECK(isBalanced(&a3));

    struct TreeNode c1 = {1, NULL, NULL};
    struct TreeNode c2 = {2, NULL, NULL};
    struct TreeNode c3 = {3, NULL, NULL};
    struct TreeNode c4 = {4, NULL, NULL};
    c1.left = &c2;
    c2.left = &c3;
    c3.left = &c4;
    CHECK(!isBalanced(&c1));

    struct TreeNode d1 = {1, NULL, NULL};
    struct TreeNode d2 = {2, NULL, NULL};
    struct TreeNode d3 = {3, NULL, NULL};
    struct TreeNode d4 = {4, NULL, NULL};
    d1.left = &d2;
    d1.right = &d3;
    d2.left = &d4;
    CHECK(isBalanced(&d1));

    puts("110. Balanced Binary Tree: OK");
    return 0;
}
