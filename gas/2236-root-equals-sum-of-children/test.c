#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    struct TreeNode l1 = {4, NULL, NULL};
    struct TreeNode r1 = {6, NULL, NULL};
    struct TreeNode root1 = {10, &l1, &r1};
    CHECK(checkTree(&root1));

    struct TreeNode l2 = {3, NULL, NULL};
    struct TreeNode r2 = {1, NULL, NULL};
    struct TreeNode root2 = {5, &l2, &r2};
    CHECK(!checkTree(&root2));

    struct TreeNode l3 = {0, NULL, NULL};
    struct TreeNode r3 = {0, NULL, NULL};
    struct TreeNode root3 = {0, &l3, &r3};
    CHECK(checkTree(&root3));

    puts("2236. Root Equals Sum of Children: OK");
    return 0;
}
