#include <stdbool.h>
#include "leetcode.h"
#include "test_util.h"

struct TreeNode *sufficientSubset(struct TreeNode *root, int limit);

int main(void)
{
    /* 1(2(-3,-5),4), limit=-1 */
    struct TreeNode a1 = {1, NULL, NULL};
    struct TreeNode a2 = {2, NULL, NULL};
    struct TreeNode a3 = {-3, NULL, NULL};
    struct TreeNode a4 = {-5, NULL, NULL};
    struct TreeNode a5 = {4, NULL, NULL};
    a1.left = &a2;
    a1.right = &a5;
    a2.left = &a3;
    a2.right = &a4;
    struct TreeNode *r = sufficientSubset(&a1, -1);
    CHECK_EQ_INT(r->val, 1);
    CHECK_EQ_INT(r->left->val, 2);
    CHECK_EQ_INT(r->left->left->val, -3);
    CHECK(r->left->right == NULL);
    CHECK_EQ_INT(r->right->val, 4);
    CHECK(r->right->left == NULL && r->right->right == NULL);

    /* 5(4(11(7,1)),8(17,4)), limit=22 */
    struct TreeNode b1 = {5, NULL, NULL};
    struct TreeNode b2 = {4, NULL, NULL};
    struct TreeNode b3 = {8, NULL, NULL};
    struct TreeNode b4 = {11, NULL, NULL};
    struct TreeNode b5 = {17, NULL, NULL};
    struct TreeNode b6 = {4, NULL, NULL};
    struct TreeNode b7 = {7, NULL, NULL};
    struct TreeNode b8 = {1, NULL, NULL};
    b1.left = &b2;
    b1.right = &b3;
    b2.left = &b4;
    b3.left = &b5;
    b3.right = &b6;
    b4.left = &b7;
    b4.right = &b8;
    struct TreeNode *r2 = sufficientSubset(&b1, 22);
    CHECK_EQ_INT(r2->val, 5);
    CHECK_EQ_INT(r2->left->left->val, 11);
    CHECK_EQ_INT(r2->left->left->left->val, 7);
    CHECK(r2->left->left->right == NULL);
    CHECK_EQ_INT(r2->right->val, 8);
    CHECK_EQ_INT(r2->right->left->val, 17);
    CHECK(r2->right->right == NULL);

    /* 单节点 10，limit=5 保留 */
    struct TreeNode c1 = {10, NULL, NULL};
    struct TreeNode *r3 = sufficientSubset(&c1, 5);
    CHECK(r3 == &c1);

    /* 1(2,3) limit=5 全剪 */
    struct TreeNode d1 = {1, NULL, NULL};
    struct TreeNode d2 = {2, NULL, NULL};
    struct TreeNode d3 = {3, NULL, NULL};
    d1.left = &d2;
    d1.right = &d3;
    CHECK(sufficientSubset(&d1, 5) == NULL);

    /* 单节点 1 limit=2 剪掉 */
    struct TreeNode f1 = {1, NULL, NULL};
    CHECK(sufficientSubset(&f1, 2) == NULL);

    /* 空树 */
    CHECK(sufficientSubset(NULL, 0) == NULL);

    puts("1080. Insufficient Nodes in Root to Leaf Paths: OK");
    return 0;
}