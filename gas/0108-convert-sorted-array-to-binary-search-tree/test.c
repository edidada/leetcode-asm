#include <stdlib.h>
#include "leetcode.h"
#include "test_util.h"

struct TreeNode *sortedArrayToBST(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 3, 4, 5};
    struct TreeNode *root = sortedArrayToBST(a1, 5);
    CHECK(root != NULL);
    CHECK_EQ_INT(root->val, 3);
    CHECK(root->left != NULL);
    CHECK_EQ_INT(root->left->val, 1);
    CHECK(root->left->right != NULL);
    CHECK_EQ_INT(root->left->right->val, 2);
    CHECK(root->right != NULL);
    CHECK_EQ_INT(root->right->val, 4);
    CHECK(root->right->right != NULL);
    CHECK_EQ_INT(root->right->right->val, 5);

    int a2[] = {7};
    struct TreeNode *one = sortedArrayToBST(a2, 1);
    CHECK_EQ_INT(one->val, 7);
    CHECK(one->left == NULL && one->right == NULL);

    int a3[] = {-10, -3, 0, 5, 9};
    struct TreeNode *r3 = sortedArrayToBST(a3, 5);
    CHECK_EQ_INT(r3->val, 0);
    CHECK_EQ_INT(r3->left->val, -10);
    CHECK_EQ_INT(r3->left->right->val, -3);
    CHECK_EQ_INT(r3->right->val, 5);
    CHECK_EQ_INT(r3->right->right->val, 9);

    puts("108. Convert Sorted Array to Binary Search Tree: OK");
    return 0;
}
