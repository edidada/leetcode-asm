#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

struct TreeNode {
    int val;
    struct TreeNode *left;
    struct TreeNode *right;
};

int averageOfSubtree(struct TreeNode *root);

int main(void)
{
    struct TreeNode a6 = {6, NULL, NULL};
    struct TreeNode a5 = {5, NULL, &a6};
    struct TreeNode a1 = {1, NULL, NULL};
    struct TreeNode a0 = {0, NULL, NULL};
    struct TreeNode a8 = {8, &a0, &a1};
    struct TreeNode a4 = {4, &a8, &a5};
    CHECK_EQ_INT(averageOfSubtree(&a4), 5);

    struct TreeNode b1 = {1, NULL, NULL};
    CHECK_EQ_INT(averageOfSubtree(&b1), 1);

    struct TreeNode c2 = {2, NULL, NULL};
    struct TreeNode c3 = {3, NULL, NULL};
    struct TreeNode c1 = {1, &c2, &c3};
    CHECK_EQ_INT(averageOfSubtree(&c1), 2);

    struct TreeNode d0 = {0, NULL, NULL};
    CHECK_EQ_INT(averageOfSubtree(&d0), 1);

    CHECK_EQ_INT(averageOfSubtree(NULL), 0);

    puts("2265. Count Nodes Equal to Average of Subtree: OK");
    return 0;
}
