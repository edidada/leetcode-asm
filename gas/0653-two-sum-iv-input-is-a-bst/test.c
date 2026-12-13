#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    struct TreeNode n2 = {2, 0, 0};
    struct TreeNode n4 = {4, 0, 0};
    struct TreeNode n7 = {7, 0, 0};
    struct TreeNode n3 = {3, &n2, &n4};
    struct TreeNode n6 = {6, 0, &n7};
    struct TreeNode n5 = {5, &n3, &n6};

    CHECK(findTarget(&n5, 9));
    CHECK(findTarget(&n5, 28));
    CHECK(!findTarget(&n5, 1));
    CHECK(!findTarget(&n5, 13));

    struct TreeNode one = {1, 0, 0};
    CHECK(!findTarget(&one, 2));

    puts("653. Two Sum IV - Input is a BST: OK");
    return 0;
}