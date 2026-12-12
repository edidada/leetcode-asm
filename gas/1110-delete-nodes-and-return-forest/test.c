#include <stdbool.h>
#include "leetcode.h"
#include "test_util.h"

struct TreeNode **delNodes(struct TreeNode *root, int *to_delete, int n, int *returnSize);

int main(void)
{
    struct TreeNode a1 = {1, NULL, NULL};
    struct TreeNode a2 = {2, NULL, NULL};
    struct TreeNode a3 = {3, NULL, NULL};
    struct TreeNode a4 = {4, NULL, NULL};
    struct TreeNode a5 = {5, NULL, NULL};
    struct TreeNode a6 = {6, NULL, NULL};
    struct TreeNode a7 = {7, NULL, NULL};
    a1.left = &a2;
    a1.right = &a3;
    a2.left = &a4;
    a2.right = &a5;
    a3.left = &a6;
    a3.right = &a7;
    int del[1] = {3};
    int sz = 0;
    struct TreeNode **r = delNodes(&a1, del, 1, &sz);
    CHECK_EQ_INT(sz, 3);
    {
        int hit = 0;
        for (int i = 0; i < 3; ++i)
            if (r[i] == &a1)
                ++hit;
        CHECK_EQ_INT(hit, 1);
        hit = 0;
        for (int i = 0; i < 3; ++i)
            if (r[i] == &a6)
                ++hit;
        CHECK_EQ_INT(hit, 1);
        hit = 0;
        for (int i = 0; i < 3; ++i)
            if (r[i] == &a7)
                ++hit;
        CHECK_EQ_INT(hit, 1);
    }
    CHECK(a1.right == NULL);
    free(r);

    struct TreeNode b1 = {1, NULL, NULL};
    struct TreeNode b2 = {2, NULL, NULL};
    struct TreeNode b3 = {3, NULL, NULL};
    b1.left = &b2;
    b1.right = &b3;
    int del2[1] = {1};
    struct TreeNode **r2 = delNodes(&b1, del2, 1, &sz);
    CHECK_EQ_INT(sz, 2);
    CHECK(r2[0] == &b2);
    CHECK(r2[1] == &b3);
    free(r2);

    struct TreeNode c1 = {1, NULL, NULL};
    struct TreeNode c2 = {2, NULL, NULL};
    struct TreeNode c3 = {3, NULL, NULL};
    c1.left = &c2;
    c1.right = &c3;
    int del3[2] = {2, 3};
    struct TreeNode **r3 = delNodes(&c1, del3, 2, &sz);
    CHECK_EQ_INT(sz, 1);
    CHECK(r3[0] == &c1);
    CHECK(c1.left == NULL && c1.right == NULL);
    free(r3);
    puts("1110. Delete Nodes And Return Forest: OK");
    return 0;
}