#include "leetcode.h"
#include "test_util.h"

int distributeCoins(struct TreeNode *root);

int main(void)
{
    struct TreeNode a0l = {0, NULL, NULL};
    struct TreeNode a0r = {0, NULL, NULL};
    struct TreeNode a3 = {3, &a0l, &a0r};
    CHECK_EQ_INT(distributeCoins(&a3), 2);

    struct TreeNode b0l = {0, NULL, NULL};
    struct TreeNode b3 = {3, NULL, NULL};
    struct TreeNode b0 = {0, &b0l, &b3};
    CHECK_EQ_INT(distributeCoins(&b0), 3);

    struct TreeNode c0 = {0, NULL, NULL};
    struct TreeNode c2 = {2, NULL, NULL};
    struct TreeNode c1 = {1, &c0, &c2};
    CHECK_EQ_INT(distributeCoins(&c1), 2);

    struct TreeNode d1 = {1, NULL, NULL};
    CHECK_EQ_INT(distributeCoins(&d1), 0);

    puts("979. Distribute Coins in Binary Tree: OK");
    return 0;
}
