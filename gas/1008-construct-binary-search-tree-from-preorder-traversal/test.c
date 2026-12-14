#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

static void inorder(struct TreeNode *r, int *buf, int *k)
{
    if (!r)
        return;
    inorder(r->left, buf, k);
    buf[(*k)++] = r->val;
    inorder(r->right, buf, k);
}

int main(void)
{
    int pre1[] = {8, 5, 1, 7, 10, 12};
    struct TreeNode *r1 = bstFromPreorder(pre1, 6);
    CHECK(r1 != NULL);
    CHECK_EQ_INT(r1->val, 8);
    CHECK_EQ_INT(r1->left->val, 5);
    CHECK_EQ_INT(r1->right->val, 10);
    int buf[8], k = 0;
    inorder(r1, buf, &k);
    CHECK_EQ_INT(k, 6);
    int exp1[] = {1, 5, 7, 8, 10, 12};
    for (int i = 0; i < 6; i++)
        CHECK_EQ_INT(buf[i], exp1[i]);

    int pre2[] = {1, 3};
    struct TreeNode *r2 = bstFromPreorder(pre2, 2);
    CHECK_EQ_INT(r2->val, 1);
    CHECK_EQ_INT(r2->left == NULL, 1);
    CHECK_EQ_INT(r2->right->val, 3);

    int pre3[] = {4};
    struct TreeNode *r3 = bstFromPreorder(pre3, 1);
    CHECK_EQ_INT(r3->val, 4);
    CHECK_EQ_INT(r3->left == NULL && r3->right == NULL, 1);

    puts("1008. Construct BST from Preorder Traversal: OK");
    return 0;
}
