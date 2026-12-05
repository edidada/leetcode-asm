#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    struct TreeNode n2a = {2, NULL, NULL};
    struct TreeNode n5 = {5, NULL, NULL};
    struct TreeNode n2b = {2, &n2a, &n5};
    struct TreeNode n7 = {7, NULL, NULL};
    struct TreeNode root = {2, &n2b, &n7};
    CHECK_EQ_INT(findSecondMinimumValue(&root), 5);

    struct TreeNode m2a = {2, NULL, NULL};
    struct TreeNode m2b = {2, NULL, NULL};
    struct TreeNode m2 = {2, &m2a, &m2b};
    struct TreeNode m5 = {5, NULL, NULL};
    struct TreeNode m7 = {7, NULL, NULL};
    struct TreeNode mroot = {2, &m2, &m5};
    m5.left = &m7;
    CHECK_EQ_INT(findSecondMinimumValue(&mroot), 5);

    struct TreeNode s1 = {2, NULL, NULL};
    struct TreeNode s2 = {2, NULL, NULL};
    struct TreeNode sroot = {2, &s1, &s2};
    CHECK_EQ_INT(findSecondMinimumValue(&sroot), -1);

    puts("671. Second Minimum Node In a Binary Tree: OK");
    return 0;
}
