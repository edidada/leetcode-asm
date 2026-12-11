#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

struct TreeNode {
    int val;
    struct TreeNode *left;
    struct TreeNode *right;
};

bool evaluateTree(struct TreeNode *root);

int main(void)
{
    struct TreeNode leaf0 = {0, NULL, NULL};
    struct TreeNode leaf1 = {1, NULL, NULL};

    CHECK(!evaluateTree(&leaf0));
    CHECK(evaluateTree(&leaf1));

    struct TreeNode or11 = {2, &leaf1, &leaf1};
    CHECK(evaluateTree(&or11));

    struct TreeNode or10 = {2, &leaf1, &leaf0};
    CHECK(evaluateTree(&or10));

    struct TreeNode or00 = {2, &leaf0, &leaf0};
    CHECK(!evaluateTree(&or00));

    struct TreeNode and11 = {3, &leaf1, &leaf1};
    CHECK(evaluateTree(&and11));

    struct TreeNode and10 = {3, &leaf1, &leaf0};
    CHECK(!evaluateTree(&and10));

    struct TreeNode and00 = {3, &leaf0, &leaf0};
    CHECK(!evaluateTree(&and00));

    struct TreeNode and01 = {3, &leaf0, &leaf1};
    struct TreeNode root1 = {2, &and01, &leaf0};
    CHECK(!evaluateTree(&root1));

    struct TreeNode or01 = {2, &leaf0, &leaf1};
    struct TreeNode root2 = {3, &leaf1, &or01};
    CHECK(evaluateTree(&root2));

    puts("2331. Evaluate Boolean Binary Tree: OK");
    return 0;
}
