#include "leetcode.h"
#include "test_util.h"

int countNodes(struct TreeNode *root);

int main(void)
{
    struct TreeNode a = {1, NULL, NULL};
    struct TreeNode b = {2, NULL, NULL};
    struct TreeNode c = {3, NULL, NULL};
    struct TreeNode d = {4, NULL, NULL};
    struct TreeNode e = {5, NULL, NULL};
    struct TreeNode f = {6, NULL, NULL};
    a.left = &b;
    a.right = &c;
    b.left = &d;
    b.right = &e;
    c.left = &f;
    CHECK_EQ_INT(countNodes(&a), 6);

    struct TreeNode g = {1, NULL, NULL};
    CHECK_EQ_INT(countNodes(&g), 1);

    CHECK_EQ_INT(countNodes(NULL), 0);

    puts("222. Count Complete Tree Nodes: OK");
    return 0;
}
