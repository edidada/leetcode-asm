#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

static int cnt;

static void pre(struct TreeNode *r, int *out) {
    if (!r) return;
    out[cnt++] = r->val;
    pre(r->left, out);
    pre(r->right, out);
}

int main(void) {
    int p1[] = {1, 2, 4, 5, 3, 6, 7};
    int q1[] = {4, 5, 2, 6, 7, 3, 1};
    int p2[] = {1};
    int q2[] = {1};
    int e1[] = {1, 2, 4, 5, 3, 6, 7};
    int out[16];

    struct TreeNode *r1 = constructFromPrePost(p1, 7, q1, 7);
    cnt = 0;
    pre(r1, out);
    CHECK_INT_ARRAY(out, e1, 7);
    CHECK_EQ_INT(r1->left->val, 2);
    CHECK_EQ_INT(r1->right->val, 3);
    CHECK_EQ_INT(r1->left->right->val, 5);

    struct TreeNode *r2 = constructFromPrePost(p2, 1, q2, 1);
    CHECK_EQ_INT(r2->val, 1);
    CHECK(r2->left == NULL && r2->right == NULL);
    puts("889. Construct Binary Tree from Preorder and Postorder Traversal: OK");
    return 0;
}