#include "leetcode.h"
#include "test_util.h"

struct TreeNode *removeLeafNodes(struct TreeNode *root, int target);

int main(void)
{
    struct TreeNode n1 = {1, NULL, NULL};
    struct TreeNode n2 = {2, NULL, NULL};
    struct TreeNode n3 = {3, NULL, NULL};
    struct TreeNode n4 = {2, NULL, NULL};
    struct TreeNode n5 = {2, NULL, NULL};
    struct TreeNode n6 = {4, NULL, NULL};
    n1.left = &n2;
    n1.right = &n3;
    n2.left = &n4;
    n3.left = &n5;
    n3.right = &n6;
    struct TreeNode *r = removeLeafNodes(&n1, 2);
    CHECK(r == &n1);
    CHECK_EQ_INT(r->val, 1);
    CHECK(r->left == NULL);
    CHECK_EQ_INT(r->right->val, 3);
    CHECK(r->right->left == NULL);
    CHECK_EQ_INT(r->right->right->val, 4);

    struct TreeNode m1 = {1, NULL, NULL};
    struct TreeNode m2 = {3, NULL, NULL};
    struct TreeNode m3 = {3, NULL, NULL};
    struct TreeNode m4 = {3, NULL, NULL};
    struct TreeNode m5 = {2, NULL, NULL};
    m1.left = &m2;
    m1.right = &m3;
    m2.left = &m4;
    m3.right = &m5;
    struct TreeNode *p = removeLeafNodes(&m1, 3);
    CHECK(p == &m1);
    CHECK_EQ_INT(p->val, 1);
    CHECK(p->left == NULL);
    CHECK_EQ_INT(p->right->val, 3);

    struct TreeNode k1 = {1, NULL, NULL};
    CHECK(removeLeafNodes(&k1, 1) == NULL);
    puts("1325. Delete Leaves With a Given Value: OK");
    return 0;
}