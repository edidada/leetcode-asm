#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    /*
     * root1:
     *      1
     *     / \
     *    2   5
     *   / \
     *  1   3
     */
    struct TreeNode a1 = {1, NULL, NULL};
    struct TreeNode a3 = {3, NULL, NULL};
    struct TreeNode a2 = {2, &a1, &a3};
    struct TreeNode a5 = {5, NULL, NULL};
    struct TreeNode root1 = {1, &a2, &a5};

    /*
     * root2:
     *      2
     *     / \
     *    1   3
     *   / \   \
     *  1   4   7
     */
    struct TreeNode b1l = {1, NULL, NULL};
    struct TreeNode b4 = {4, NULL, NULL};
    struct TreeNode b1 = {1, &b1l, &b4};
    struct TreeNode b7 = {7, NULL, NULL};
    struct TreeNode b3 = {3, NULL, &b7};
    struct TreeNode b2 = {2, &b1, &b3};

    struct TreeNode *merged = mergeTrees(&root1, &b2);
    CHECK(merged == &root1);
    CHECK_EQ_INT(merged->val, 3);
    CHECK_EQ_INT(merged->left->val, 3);
    CHECK_EQ_INT(merged->right->val, 8);
    CHECK_EQ_INT(merged->left->left->val, 2);
    CHECK_EQ_INT(merged->left->right->val, 7);
    CHECK_EQ_INT(merged->right->right->val, 7);
    CHECK(merged->right->left == NULL);

    CHECK(mergeTrees(NULL, NULL) == NULL);

    struct TreeNode single1 = {5, NULL, NULL};
    struct TreeNode single2 = {7, NULL, NULL};
    merged = mergeTrees(&single1, NULL);
    CHECK(merged == &single1);
    merged = mergeTrees(NULL, &single2);
    CHECK(merged == &single2);

    puts("617. Merge Two Binary Trees: OK");
    return 0;
}
