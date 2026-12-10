#include "leetcode.h"
#include "test_util.h"

int rangeSumBST(struct TreeNode *root, int low, int high);

int main(void)
{
    struct TreeNode n10 = {10, NULL, NULL};
    struct TreeNode n5 = {5, NULL, NULL};
    struct TreeNode n15 = {15, NULL, NULL};
    struct TreeNode n3 = {3, NULL, NULL};
    struct TreeNode n7 = {7, NULL, NULL};
    struct TreeNode n18 = {18, NULL, NULL};
    n5.left = &n3;
    n5.right = &n7;
    n15.right = &n18;
    n10.left = &n5;
    n10.right = &n15;

    CHECK_EQ_INT(rangeSumBST(&n10, 7, 15), 32);
    CHECK_EQ_INT(rangeSumBST(&n10, 10, 15), 25);
    CHECK_EQ_INT(rangeSumBST(&n10, 3, 18), 58);
    CHECK_EQ_INT(rangeSumBST(NULL, 1, 2), 0);

    puts("938. Range Sum of BST: OK");
    return 0;
}
