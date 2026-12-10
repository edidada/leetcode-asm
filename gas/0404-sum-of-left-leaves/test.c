#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    struct TreeNode n15 = {15, NULL, NULL};
    struct TreeNode n7 = {7, NULL, NULL};
    struct TreeNode n20 = {20, &n15, &n7};
    struct TreeNode n9 = {9, NULL, NULL};
    struct TreeNode root = {3, &n9, &n20};

    CHECK_EQ_INT(sumOfLeftLeaves(&root), 24);

    struct TreeNode n4 = {4, NULL, NULL};
    struct TreeNode n2 = {2, &n4, NULL};
    struct TreeNode n5 = {5, NULL, NULL};
    struct TreeNode root2 = {1, &n2, &n5};
    CHECK_EQ_INT(sumOfLeftLeaves(&root2), 4);

    struct TreeNode single = {1, NULL, NULL};
    CHECK_EQ_INT(sumOfLeftLeaves(&single), 0);
    CHECK_EQ_INT(sumOfLeftLeaves(NULL), 0);

    struct TreeNode left = {2, NULL, NULL};
    struct TreeNode root3 = {1, &left, NULL};
    CHECK_EQ_INT(sumOfLeftLeaves(&root3), 2);

    puts("404. Sum of Left Leaves: OK");
    return 0;
}
