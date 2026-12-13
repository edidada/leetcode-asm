#include "leetcode.h"
#include "test_util.h"

int flipEquiv(struct TreeNode *root1, struct TreeNode *root2);

int main(void)
{
    struct TreeNode a1 = {1, NULL, NULL};
    struct TreeNode a2 = {2, NULL, NULL};
    struct TreeNode a3 = {3, NULL, NULL};
    struct TreeNode a4 = {4, NULL, NULL};
    struct TreeNode a5 = {5, NULL, NULL};
    struct TreeNode a6 = {6, NULL, NULL};
    struct TreeNode a7 = {7, NULL, NULL};
    struct TreeNode a8 = {8, NULL, NULL};
    a1.left = &a2;
    a1.right = &a3;
    a2.left = &a4;
    a2.right = &a5;
    a3.left = &a6;
    a5.left = &a7;
    a5.right = &a8;

    struct TreeNode b1 = {1, NULL, NULL};
    struct TreeNode b2 = {2, NULL, NULL};
    struct TreeNode b3 = {3, NULL, NULL};
    struct TreeNode b4 = {4, NULL, NULL};
    struct TreeNode b5 = {5, NULL, NULL};
    struct TreeNode b6 = {6, NULL, NULL};
    struct TreeNode b7 = {7, NULL, NULL};
    struct TreeNode b8 = {8, NULL, NULL};
    b1.left = &b3;
    b1.right = &b2;
    b2.left = &b4;
    b2.right = &b5;
    b3.left = &b6;
    b5.left = &b8;
    b5.right = &b7;

    CHECK(flipEquiv(&a1, &b1) != 0);
    CHECK(flipEquiv(&a1, &a1) != 0);
    CHECK(flipEquiv(&a1, NULL) == 0);
    CHECK(flipEquiv(NULL, NULL) != 0);

    a6.val = 9;
    CHECK(flipEquiv(&a1, &b1) == 0);

    puts("951. Flip Equivalent Binary Trees: OK");
    return 0;
}
