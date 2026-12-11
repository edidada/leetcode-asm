#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

struct TreeNode {
    int val;
    struct TreeNode *left;
    struct TreeNode *right;
};

int minimumOperations(struct TreeNode *root);

static struct TreeNode pool[64];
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
    struct TreeNode *single = node(1, NULL, NULL);
    CHECK_EQ_INT(minimumOperations(single), 0);

    /* 每层已经有序 */
    struct TreeNode *b2 = node(1, NULL, NULL);
    struct TreeNode *b3 = node(5, NULL, NULL);
    struct TreeNode *l1 = node(3, b2, b3);
    struct TreeNode *r1 = node(4, NULL, NULL);
    struct TreeNode *sorted_tree = node(2, l1, r1);
    CHECK_EQ_INT(minimumOperations(sorted_tree), 0);

    /* [3,2] 需要一次交换 */
    struct TreeNode *c1 = node(2, NULL, NULL);
    struct TreeNode *c2 = node(3, NULL, NULL);
    struct TreeNode *small_swap = node(1, c2, c1);
    CHECK_EQ_INT(minimumOperations(small_swap), 1);

    /* 层 [4,3,1,2] 需要两次交换 */
    struct TreeNode *d1 = node(4, NULL, NULL);
    struct TreeNode *d2 = node(3, NULL, NULL);
    struct TreeNode *d3 = node(2, NULL, NULL);
    struct TreeNode *d4 = node(1, NULL, NULL);
    struct TreeNode *dl = node(5, d1, d2);
    struct TreeNode *dr = node(6, d3, d4);
    struct TreeNode *two_swaps = node(10, dl, dr);
    CHECK_EQ_INT(minimumOperations(two_swaps), 2);

    /* 层 [6,5] 一次交换，层 [1,3] 有序 */
    struct TreeNode *e1 = node(1, NULL, NULL);
    struct TreeNode *e2 = node(3, NULL, NULL);
    struct TreeNode *e3 = node(5, NULL, NULL);
    struct TreeNode *e4 = node(6, NULL, NULL);
    struct TreeNode *el = node(2, e1, e2);
    struct TreeNode *er = node(7, e4, e3);
    struct TreeNode *mixed = node(4, el, er);
    CHECK_EQ_INT(minimumOperations(mixed), 1);

    /* 只有两个叶子且逆序 */
    struct TreeNode *f1 = node(1, NULL, NULL);
    struct TreeNode *f2 = node(2, NULL, NULL);
    struct TreeNode *f3 = node(2, f2, f1);
    CHECK_EQ_INT(minimumOperations(f3), 1);

    puts("2471. Minimum Number of Operations to Sort a Binary Tree by "
         "Level: OK");
    return 0;
}
