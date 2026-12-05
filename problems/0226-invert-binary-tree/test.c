#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    struct TreeNode n1 = {1, NULL, NULL};
    struct TreeNode n3 = {3, NULL, NULL};
    struct TreeNode n6 = {6, NULL, NULL};
    struct TreeNode n9 = {9, NULL, NULL};
    struct TreeNode n2 = {2, &n1, &n3};
    struct TreeNode n7 = {7, &n6, &n9};
    struct TreeNode root = {4, &n2, &n7};

    struct TreeNode *result = invertTree(&root);
    CHECK(result == &root);
    CHECK(result->left == &n7);
    CHECK(result->right == &n2);
    CHECK(result->left->left == &n9);
    CHECK(result->left->right == &n6);
    CHECK(result->right->left == &n3);
    CHECK(result->right->right == &n1);

    CHECK(invertTree(NULL) == NULL);

    struct TreeNode single = {1, NULL, NULL};
    result = invertTree(&single);
    CHECK(result == &single);
    CHECK(result->left == NULL && result->right == NULL);

    puts("226. Invert Binary Tree: OK");
    return 0;
}
