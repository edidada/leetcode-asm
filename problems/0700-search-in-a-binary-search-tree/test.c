#include "leetcode.h"
#include "test_util.h"

struct TreeNode *searchBST(struct TreeNode *root, int val);

int main(void)
{
    struct TreeNode n1 = {1, NULL, NULL};
    struct TreeNode n3 = {3, NULL, NULL};
    struct TreeNode n2 = {2, &n1, &n3};
    struct TreeNode n7 = {7, NULL, NULL};
    struct TreeNode n4 = {4, &n2, &n7};

    struct TreeNode *r = searchBST(&n4, 2);
    CHECK(r == &n2);
    CHECK_EQ_INT(r->val, 2);
    CHECK(r->left == &n1);
    CHECK(r->right == &n3);

    CHECK(searchBST(&n4, 5) == NULL);

    struct TreeNode *r2 = searchBST(&n4, 7);
    CHECK(r2 == &n7);

    puts("700. Search in a Binary Search Tree: OK");
    return 0;
}
