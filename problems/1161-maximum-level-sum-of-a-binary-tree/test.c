#include "leetcode.h"
#include "test_util.h"

int maxLevelSum(struct TreeNode *root);

int main(void)
{
    struct TreeNode a1 = {1, NULL, NULL};
    struct TreeNode a2 = {7, NULL, NULL};
    struct TreeNode a3 = {0, NULL, NULL};
    struct TreeNode a4 = {7, NULL, NULL};
    struct TreeNode a5 = {-8, NULL, NULL};
    a1.left = &a2;
    a1.right = &a3;
    a2.left = &a4;
    a2.right = &a5;
    CHECK_EQ_INT(maxLevelSum(&a1), 2);

    struct TreeNode b1 = {989, NULL, NULL};
    struct TreeNode b2 = {10250, NULL, NULL};
    struct TreeNode b3 = {98693, NULL, NULL};
    struct TreeNode b4 = {-89388, NULL, NULL};
    struct TreeNode b5 = {-32127, NULL, NULL};
    struct TreeNode b6 = {-32127, NULL, NULL};
    b1.left = &b2;
    b1.right = &b3;
    b3.left = &b4;
    b4.right = &b5;
    b5.left = &b6;
    CHECK_EQ_INT(maxLevelSum(&b1), 2);

    struct TreeNode c1 = {-100, NULL, NULL};
    struct TreeNode c2 = {-200, NULL, NULL};
    struct TreeNode c3 = {-300, NULL, NULL};
    c1.left = &c2;
    c1.right = &c3;
    CHECK_EQ_INT(maxLevelSum(&c1), 1);
    puts("1161. Maximum Level Sum of a Binary Tree: OK");
    return 0;
}