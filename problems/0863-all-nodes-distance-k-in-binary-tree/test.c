#include "leetcode.h"
#include "test_util.h"

int *distanceK(struct TreeNode *root, struct TreeNode *target, int k, int *returnSize);

static struct TreeNode pool[16];
static int used;

static struct TreeNode *mk(int v)
{
    struct TreeNode *n = &pool[used++];
    n->val = v;
    n->left = n->right = NULL;
    return n;
}

int main(void)
{
    int rs = 0;
    used = 0;
    struct TreeNode *r3 = mk(3), *n5 = mk(5), *n1 = mk(1), *n6 = mk(6);
    struct TreeNode *n2 = mk(2), *n0 = mk(0), *n8 = mk(8), *n7 = mk(7), *n4 = mk(4);
    r3->left = n5; r3->right = n1;
    n5->left = n6; n5->right = n2;
    n1->left = n0; n1->right = n8;
    n2->left = n7; n2->right = n4;
    int *a = distanceK(r3, n5, 2, &rs);
    int ea[] = {7, 4, 1};
    CHECK_EQ_INT(rs, 3);
    CHECK_INT_ARRAY(a, ea, 3);

    used = 0;
    struct TreeNode *x1 = mk(1), *x2 = mk(2), *x3 = mk(3);
    x1->left = x2; x1->right = x3;
    int *b = distanceK(x1, x1, 1, &rs);
    int eb[] = {2, 3};
    CHECK_EQ_INT(rs, 2);
    CHECK_INT_ARRAY(b, eb, 2);

    int *c = distanceK(x1, x1, 5, &rs);
    CHECK_EQ_INT(rs, 0);

    puts("863. All Nodes Distance K in Binary Tree: OK");
    return 0;
}