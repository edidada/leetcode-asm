#include <stdbool.h>
#include "leetcode.h"
#include "test_util.h"

bool isSubtree(struct TreeNode *root, struct TreeNode *subRoot);

int main(void)
{
    struct TreeNode t1 = {1, NULL, NULL};
    struct TreeNode t2 = {2, NULL, NULL};
    struct TreeNode t4 = {4, NULL, NULL};
    struct TreeNode t5 = {5, NULL, NULL};
    struct TreeNode t3 = {3, NULL, NULL};
    t4.left = &t1;
    t4.right = &t2;
    t3.left = &t4;
    t3.right = &t5;

    struct TreeNode s4 = {4, NULL, NULL};
    struct TreeNode s1 = {1, NULL, NULL};
    struct TreeNode s2 = {2, NULL, NULL};
    s4.left = &s1;
    s4.right = &s2;

    CHECK(isSubtree(&t3, &s4));

    struct TreeNode u4 = {4, NULL, NULL};
    struct TreeNode u1 = {1, NULL, NULL};
    u4.left = &u1;
    CHECK(!isSubtree(&t3, &u4));

    struct TreeNode v2 = {2, NULL, NULL};
    CHECK(isSubtree(&t3, &v2));

    puts("572. Subtree of Another Tree: OK");
    return 0;
}
