#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

struct TreeNode {
    int val;
    struct TreeNode *left;
    struct TreeNode *right;
};

long long kthLargestLevelSum(struct TreeNode *root, int k);

int main(void)
{
    struct TreeNode t2 = {2, NULL, NULL};
    struct TreeNode t1 = {1, NULL, NULL};
    struct TreeNode t3 = {3, NULL, NULL};
    struct TreeNode t8 = {8, &t2, &t1};
    struct TreeNode t4 = {4, NULL, &t3};
    struct TreeNode root = {5, &t8, &t4};

    CHECK_EQ_INT(kthLargestLevelSum(&root, 1), 12);
    CHECK_EQ_INT(kthLargestLevelSum(&root, 2), 6);
    CHECK_EQ_INT(kthLargestLevelSum(&root, 3), 5);
    CHECK_EQ_INT(kthLargestLevelSum(&root, 4), -1);

    struct TreeNode single = {7, NULL, NULL};
    CHECK_EQ_INT(kthLargestLevelSum(&single, 1), 7);

    struct TreeNode c4 = {4, NULL, NULL};
    struct TreeNode c5 = {5, NULL, NULL};
    struct TreeNode c6 = {6, NULL, NULL};
    struct TreeNode c7 = {7, NULL, NULL};
    struct TreeNode c2 = {2, &c4, &c5};
    struct TreeNode c3 = {3, &c6, &c7};
    struct TreeNode c1 = {1, &c2, &c3};
    CHECK_EQ_INT(kthLargestLevelSum(&c1, 1), 22);
    CHECK_EQ_INT(kthLargestLevelSum(&c1, 2), 5);
    CHECK_EQ_INT(kthLargestLevelSum(&c1, 3), 1);
    CHECK_EQ_INT(kthLargestLevelSum(&c1, 4), -1);

    CHECK_EQ_INT(kthLargestLevelSum(NULL, 1), -1);

    puts("2583. Kth Largest Sum in a Binary Tree: OK");
    return 0;
}
