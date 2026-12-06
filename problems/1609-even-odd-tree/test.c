#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

struct TreeNode {
    int val;
    struct TreeNode *left;
    struct TreeNode *right;
};

bool isEvenOddTree(struct TreeNode *root);

static struct TreeNode pool[32];
static int pool_used;

static struct TreeNode *node(int val, struct TreeNode *left,
                             struct TreeNode *right)
{
    struct TreeNode *p = &pool[pool_used++];
    p->val = val;
    p->left = left;
    p->right = right;
    return p;
}

int main(void)
{
    struct TreeNode *n3 = node(3, NULL, NULL);
    struct TreeNode *n5 = node(5, NULL, NULL);
    struct TreeNode *n7 = node(7, NULL, NULL);
    struct TreeNode *n9 = node(9, NULL, NULL);
    struct TreeNode *left = node(4, n3, n5);
    struct TreeNode *right = node(2, n7, n9);
    struct TreeNode *root = node(1, left, right);
    CHECK(isEvenOddTree(root));

    struct TreeNode *bad_root = node(2, NULL, NULL);
    CHECK(!isEvenOddTree(bad_root));

    struct TreeNode *o1 = node(7, NULL, NULL);
    struct TreeNode *o2 = node(3, NULL, NULL);
    struct TreeNode *o3 = node(5, NULL, NULL);
    struct TreeNode *o4 = node(9, NULL, NULL);
    struct TreeNode *bad_left = node(4, o1, o2);
    struct TreeNode *bad_right = node(2, o3, o4);
    struct TreeNode *bad_order = node(1, bad_left, bad_right);
    CHECK(!isEvenOddTree(bad_order));

    struct TreeNode *p1 = node(4, NULL, NULL);
    struct TreeNode *p2 = node(3, NULL, NULL);
    struct TreeNode *bad_parity = node(1, p1, p2);
    CHECK(!isEvenOddTree(bad_parity));

    puts("1609. Even Odd Tree: OK");
    return 0;
}
