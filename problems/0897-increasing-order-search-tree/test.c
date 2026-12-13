#include "leetcode.h"
#include "test_util.h"

struct TreeNode *increasingBST(struct TreeNode *root);

int main(void)
{
    struct TreeNode n2 = {2, NULL, NULL};
    struct TreeNode n4 = {4, NULL, NULL};
    struct TreeNode n3 = {3, &n2, &n4};
    struct TreeNode n7 = {7, NULL, NULL};
    struct TreeNode n9 = {9, NULL, NULL};
    struct TreeNode n8 = {8, &n7, &n9};
    struct TreeNode n6 = {6, NULL, &n8};
    struct TreeNode n5 = {5, &n3, &n6};

    struct TreeNode *r = increasingBST(&n5);
    int want[] = {2, 3, 4, 5, 6, 7, 8, 9};
    int i;
    struct TreeNode *cur = r;
    for (i = 0; i < 8; i++) {
        CHECK(cur != NULL);
        if (cur == NULL) break;
        CHECK_EQ_INT(cur->val, want[i]);
        CHECK(cur->left == NULL);
        cur = cur->right;
    }
    CHECK(cur == NULL);

    struct TreeNode s1 = {1, NULL, NULL};
    struct TreeNode *r2 = increasingBST(&s1);
    CHECK(r2 == &s1);
    CHECK(s1.left == NULL);
    CHECK(s1.right == NULL);

    puts("897. Increasing Order Search Tree: OK");
    return 0;
}
