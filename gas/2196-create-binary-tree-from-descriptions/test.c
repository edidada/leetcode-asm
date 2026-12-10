#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

struct TreeNode {
    int val;
    struct TreeNode *left;
    struct TreeNode *right;
};

struct TreeNode *createBinaryTree(int **descriptions, int descriptionsSize,
                                  int *descriptionsColSize);

int main(void)
{
    int a1[] = {20, 15, 1};
    int a2[] = {20, 17, 0};
    int a3[] = {50, 20, 1};
    int a4[] = {50, 80, 0};
    int a5[] = {80, 19, 1};
    int col[] = {3, 3, 3, 3, 3};
    int *desc1[] = {a1, a2, a3, a4, a5};

    struct TreeNode *root = createBinaryTree(desc1, 5, col);
    CHECK(root != NULL);
    CHECK_EQ_INT(root->val, 50);
    CHECK(root->left != NULL);
    CHECK(root->right != NULL);
    CHECK_EQ_INT(root->left->val, 20);
    CHECK_EQ_INT(root->right->val, 80);
    CHECK(root->left->left != NULL);
    CHECK(root->left->right != NULL);
    CHECK_EQ_INT(root->left->left->val, 15);
    CHECK_EQ_INT(root->left->right->val, 17);
    CHECK(root->right->left != NULL);
    CHECK_EQ_INT(root->right->left->val, 19);
    CHECK(root->right->right == NULL);

    int b1[] = {1, 2, 1};
    int *desc2[] = {b1};
    int col2[] = {3};
    struct TreeNode *root2 = createBinaryTree(desc2, 1, col2);
    CHECK(root2 != NULL);
    CHECK_EQ_INT(root2->val, 1);
    CHECK(root2->left != NULL);
    CHECK_EQ_INT(root2->left->val, 2);
    CHECK(root2->right == NULL);

    int c1[] = {4, 7, 0};
    int c2[] = {7, 5, 1};
    int *desc3[] = {c1, c2};
    int col3[] = {3, 3};
    struct TreeNode *root3 = createBinaryTree(desc3, 2, col3);
    CHECK(root3 != NULL);
    CHECK_EQ_INT(root3->val, 4);
    CHECK(root3->right != NULL);
    CHECK_EQ_INT(root3->right->val, 7);
    CHECK(root3->right->left != NULL);
    CHECK_EQ_INT(root3->right->left->val, 5);

    puts("2196. Create Binary Tree From Descriptions: OK");
    return 0;
}
