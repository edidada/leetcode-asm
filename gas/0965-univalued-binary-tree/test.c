#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    struct TreeNode a1 = {1, NULL, NULL};
    struct TreeNode a2 = {1, NULL, NULL};
    struct TreeNode a3 = {1, NULL, NULL};
    struct TreeNode a4 = {1, NULL, NULL};
    struct TreeNode a5 = {1, NULL, NULL};
    struct TreeNode n2 = {1, &a1, &a2};
    struct TreeNode n3 = {1, &a3, &a4};
    struct TreeNode root = {1, &n2, &n3};
    a5.val = 1;
    (void)a5;
    CHECK(isUnivalTree(&root));

    struct TreeNode b1 = {2, NULL, NULL};
    struct TreeNode b2 = {2, NULL, NULL};
    struct TreeNode b3 = {2, NULL, NULL};
    struct TreeNode bad = {2, &b1, &b2};
    b2.right = &b3;
    b3.val = 3;
    CHECK(!isUnivalTree(&bad));

    CHECK(isUnivalTree(NULL));

    struct TreeNode single = {7, NULL, NULL};
    CHECK(isUnivalTree(&single));

    puts("965. Univalued Binary Tree: OK");
    return 0;
}
