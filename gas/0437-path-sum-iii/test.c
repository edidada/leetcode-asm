#include "leetcode.h"
#include "test_util.h"

int pathSum437(struct TreeNode *root, int targetSum);

int main(void)
{
    {
        struct TreeNode n10 = {10, NULL, NULL}, n5 = {5, NULL, NULL}, nm3 = {-3, NULL, NULL};
        struct TreeNode n3a = {3, NULL, NULL}, n2a = {2, NULL, NULL}, n11 = {11, NULL, NULL};
        struct TreeNode n3b = {3, NULL, NULL}, nm2 = {-2, NULL, NULL}, n1 = {1, NULL, NULL};
        n10.left = &n5; n10.right = &nm3;
        n5.left = &n3a; n5.right = &n2a;
        nm3.right = &n11;
        n3a.left = &n3b; n3a.right = &nm2;
        n2a.right = &n1;
        CHECK_EQ_INT(pathSum437(&n10, 8), 3);
    }
    {
        struct TreeNode a = {5, NULL, NULL}, b = {4, NULL, NULL}, c = {8, NULL, NULL};
        struct TreeNode d = {11, NULL, NULL}, e = {13, NULL, NULL}, f = {4, NULL, NULL};
        struct TreeNode g = {7, NULL, NULL}, h = {2, NULL, NULL}, i = {5, NULL, NULL};
        struct TreeNode j = {1, NULL, NULL};
        a.left = &b; a.right = &c;
        b.left = &d;
        c.left = &e; c.right = &f;
        d.left = &g; d.right = &h;
        f.left = &i; f.right = &j;
        CHECK_EQ_INT(pathSum437(&a, 22), 3);
    }
    {
        CHECK_EQ_INT(pathSum437(NULL, 0), 0);
    }
    puts("437. Path Sum III: OK");
    return 0;
}