#include "leetcode.h"
#include "test_util.h"

int isCousins(struct TreeNode *root, int x, int y);

int main(void)
{
    struct TreeNode a4 = {4, NULL, NULL};
    struct TreeNode a3 = {3, NULL, NULL};
    struct TreeNode a2 = {2, &a4, NULL};
    struct TreeNode a1 = {1, &a2, &a3};
    CHECK(isCousins(&a1, 4, 3) == 0);

    struct TreeNode b4 = {4, NULL, NULL};
    struct TreeNode b5 = {5, NULL, NULL};
    struct TreeNode b2 = {2, NULL, &b4};
    struct TreeNode b3 = {3, NULL, &b5};
    struct TreeNode b1 = {1, &b2, &b3};
    CHECK(isCousins(&b1, 5, 4) != 0);
    CHECK(isCousins(&b1, 2, 3) == 0);
    CHECK(isCousins(&b1, 2, 4) == 0);
    CHECK(isCousins(&b1, 1, 4) == 0);

    puts("993. Cousins in Binary Tree: OK");
    return 0;
}
