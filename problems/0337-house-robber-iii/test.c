#include "leetcode.h"
#include "test_util.h"

int rob3(struct TreeNode *root);

int main(void)
{
    struct TreeNode a = {3, NULL, NULL};
    struct TreeNode b = {2, NULL, NULL};
    struct TreeNode c = {3, NULL, NULL};
    struct TreeNode d = {3, NULL, NULL};
    struct TreeNode e = {1, NULL, NULL};
    a.left = &b;
    a.right = &c;
    b.right = &d;
    c.right = &e;
    CHECK_EQ_INT(rob3(&a), 7);

    struct TreeNode f = {3, NULL, NULL};
    struct TreeNode g = {4, NULL, NULL};
    struct TreeNode h = {5, NULL, NULL};
    struct TreeNode i = {1, NULL, NULL};
    struct TreeNode j = {3, NULL, NULL};
    struct TreeNode k = {1, NULL, NULL};
    f.left = &g;
    f.right = &h;
    g.left = &i;
    g.right = &j;
    h.right = &k;
    CHECK_EQ_INT(rob3(&f), 9);

    struct TreeNode l = {4, NULL, NULL};
    CHECK_EQ_INT(rob3(&l), 4);

    CHECK_EQ_INT(rob3(NULL), 0);

    puts("337. House Robber III: OK");
    return 0;
}
