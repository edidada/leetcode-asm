#include "leetcode.h"
#include "test_util.h"

int sumRootToLeaf(struct TreeNode *root);

int main(void)
{
    struct TreeNode n1 = {1, NULL, NULL};
    CHECK_EQ_INT(sumRootToLeaf(&n1), 1);
    CHECK_EQ_INT(sumRootToLeaf(NULL), 0);

    struct TreeNode a1 = {1, NULL, NULL};
    struct TreeNode a0 = {0, NULL, NULL};
    a1.left = &a0;
    CHECK_EQ_INT(sumRootToLeaf(&a1), 2);

    struct TreeNode t1 = {1, NULL, NULL};
    struct TreeNode t0a = {0, NULL, NULL};
    struct TreeNode t0b = {0, NULL, NULL};
    struct TreeNode t0c = {0, NULL, NULL};
    struct TreeNode t1a = {1, NULL, NULL};
    struct TreeNode t0d = {0, NULL, NULL};
    struct TreeNode t1b = {1, NULL, NULL};
    t0a.right = &t1a;
    t0b.left = &t0d;
    t0c.right = &t1b;
    t1.left = &t0a;
    t1.right = &t0b;
    CHECK_EQ_INT(sumRootToLeaf(&t1), 9);

    puts("1022. Sum of Root To Leaf Binary Numbers: OK");
    return 0;
}
