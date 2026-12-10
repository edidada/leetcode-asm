#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

struct TreeNode {
    int val;
    struct TreeNode *left;
    struct TreeNode *right;
};

struct TreeNode *getTargetCopy(struct TreeNode *original,
                               struct TreeNode *cloned,
                               struct TreeNode *target);

int main(void)
{
    struct TreeNode o4 = {4, NULL, NULL};
    struct TreeNode o6 = {6, NULL, NULL};
    struct TreeNode o19 = {19, NULL, NULL};
    struct TreeNode o3 = {3, &o6, &o19};
    struct TreeNode original = {7, &o4, &o3};

    struct TreeNode c4 = {4, NULL, NULL};
    struct TreeNode c6 = {6, NULL, NULL};
    struct TreeNode c19 = {19, NULL, NULL};
    struct TreeNode c3 = {3, &c6, &c19};
    struct TreeNode clone = {7, &c4, &c3};

    CHECK(getTargetCopy(&original, &clone, &o3) == &c3);
    CHECK(getTargetCopy(&original, &clone, &o19) == &c19);
    CHECK(getTargetCopy(&original, &clone, &original) == &clone);
    CHECK(getTargetCopy(&original, &clone, &o6) == &c6);
    CHECK(getTargetCopy(&original, &clone, &o4) == &c4);

    puts("1379. Find a Corresponding Node of a Binary Tree in a Clone of That Tree: OK");
    return 0;
}
