#include "leetcode.h"
#include "test_util.h"

int deepestLeavesSum(struct TreeNode *root);

int main(void)
{
    struct TreeNode n1 = {1, NULL, NULL};
    struct TreeNode n2 = {2, NULL, NULL};
    struct TreeNode n3 = {3, NULL, NULL};
    struct TreeNode n4 = {4, NULL, NULL};
    struct TreeNode n5 = {5, NULL, NULL};
    struct TreeNode n6 = {6, NULL, NULL};
    struct TreeNode n7 = {7, NULL, NULL};
    struct TreeNode n8 = {8, NULL, NULL};
    n1.left = &n2;
    n1.right = &n3;
    n2.left = &n4;
    n2.right = &n5;
    n3.right = &n6;
    n4.left = &n7;
    n6.right = &n8;
    CHECK_EQ_INT(deepestLeavesSum(&n1), 15);

    struct TreeNode m1 = {6, NULL, NULL};
    struct TreeNode m2 = {7, NULL, NULL};
    struct TreeNode m3 = {8, NULL, NULL};
    struct TreeNode m4 = {2, NULL, NULL};
    struct TreeNode m5 = {7, NULL, NULL};
    struct TreeNode m6 = {1, NULL, NULL};
    struct TreeNode m7 = {3, NULL, NULL};
    struct TreeNode m8 = {9, NULL, NULL};
    struct TreeNode m9 = {1, NULL, NULL};
    struct TreeNode m10 = {4, NULL, NULL};
    struct TreeNode m11 = {5, NULL, NULL};
    m1.left = &m2;
    m1.right = &m3;
    m2.left = &m4;
    m2.right = &m5;
    m3.left = &m6;
    m3.right = &m7;
    m4.left = &m8;
    m5.left = &m9;
    m5.right = &m10;
    m6.right = &m11;
    CHECK_EQ_INT(deepestLeavesSum(&m1), 19);

    struct TreeNode s1 = {42, NULL, NULL};
    CHECK_EQ_INT(deepestLeavesSum(&s1), 42);
    puts("1302. Deepest Leaves Sum: OK");
    return 0;
}