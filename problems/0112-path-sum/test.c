#include <stdbool.h>
#include "leetcode.h"
#include "test_util.h"

bool hasPathSum(struct TreeNode *root, int targetSum);

int main(void)
{
    struct TreeNode n5 = {5, NULL, NULL};
    struct TreeNode n4 = {4, NULL, NULL};
    struct TreeNode n8 = {8, NULL, NULL};
    struct TreeNode n11 = {11, NULL, NULL};
    struct TreeNode n13 = {13, NULL, NULL};
    struct TreeNode n4b = {4, NULL, NULL};
    struct TreeNode n7 = {7, NULL, NULL};
    struct TreeNode n2 = {2, NULL, NULL};
    struct TreeNode n1 = {1, NULL, NULL};
    n11.left = &n7;
    n11.right = &n2;
    n4.left = &n11;
    n8.left = &n13;
    n8.right = &n4b;
    n5.left = &n4;
    n5.right = &n8;
    n4b.right = &n1;

    CHECK(hasPathSum(&n5, 22));
    CHECK(!hasPathSum(&n5, 23));
    CHECK(!hasPathSum(NULL, 0));
    CHECK(hasPathSum(&n5, 26));
    CHECK(hasPathSum(&n5, 18));

    struct TreeNode single = {7, NULL, NULL};
    CHECK(hasPathSum(&single, 7));
    CHECK(!hasPathSum(&single, 3));

    puts("112. Path Sum: OK");
    return 0;
}
