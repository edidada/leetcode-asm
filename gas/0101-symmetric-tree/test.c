#include <stdbool.h>
#include "leetcode.h"
#include "test_util.h"

bool isSymmetric(struct TreeNode *root);

int main(void)
{
    struct TreeNode l3 = {3, NULL, NULL};
    struct TreeNode l4 = {4, NULL, NULL};
    struct TreeNode r4 = {4, NULL, NULL};
    struct TreeNode r3 = {3, NULL, NULL};
    struct TreeNode left = {2, &l3, &l4};
    struct TreeNode right = {2, &r4, &r3};
    struct TreeNode root = {1, &left, &right};
    CHECK(isSymmetric(&root));
    CHECK(isSymmetric(NULL));

    struct TreeNode s0 = {1, NULL, NULL};
    CHECK(isSymmetric(&s0));

    struct TreeNode b3a = {3, NULL, NULL};
    struct TreeNode b3b = {3, NULL, NULL};
    struct TreeNode bl = {2, NULL, &b3a};
    struct TreeNode br = {2, NULL, &b3b};
    struct TreeNode broot = {1, &bl, &br};
    CHECK(!isSymmetric(&broot));

    struct TreeNode c2 = {2, NULL, NULL};
    struct TreeNode croot = {1, &c2, NULL};
    CHECK(!isSymmetric(&croot));

    puts("101. Symmetric Tree: OK");
    return 0;
}
