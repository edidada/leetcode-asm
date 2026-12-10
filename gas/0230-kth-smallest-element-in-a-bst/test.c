#include "leetcode.h"
#include "test_util.h"

int kthSmallest(struct TreeNode *root, int k);

int main(void)
{
    struct TreeNode n3 = {3, NULL, NULL};
    struct TreeNode n1 = {1, NULL, NULL};
    struct TreeNode n4 = {4, NULL, NULL};
    struct TreeNode n2 = {2, NULL, NULL};
    n3.left = &n1;
    n3.right = &n4;
    n1.right = &n2;
    CHECK_EQ_INT(kthSmallest(&n3, 1), 1);
    CHECK_EQ_INT(kthSmallest(&n3, 2), 2);
    CHECK_EQ_INT(kthSmallest(&n3, 3), 3);
    CHECK_EQ_INT(kthSmallest(&n3, 4), 4);

    struct TreeNode s = {1, NULL, NULL};
    CHECK_EQ_INT(kthSmallest(&s, 1), 1);

    puts("230. Kth Smallest Element in a BST: OK");
    return 0;
}
