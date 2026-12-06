#include <stdbool.h>
#include "leetcode.h"
#include "test_util.h"

bool isSameTree(struct TreeNode *p, struct TreeNode *q);

int main(void)
{
    struct TreeNode p1 = {1, NULL, NULL};
    struct TreeNode p2 = {2, NULL, NULL};
    struct TreeNode p3 = {3, NULL, NULL};
    p1.left = &p2;
    p1.right = &p3;

    struct TreeNode q1 = {1, NULL, NULL};
    struct TreeNode q2 = {2, NULL, NULL};
    struct TreeNode q3 = {3, NULL, NULL};
    q1.left = &q2;
    q1.right = &q3;

    CHECK(isSameTree(&p1, &q1));
    CHECK(isSameTree(NULL, NULL));

    q3.val = 4;
    CHECK(!isSameTree(&p1, &q1));

    struct TreeNode single = {1, NULL, NULL};
    CHECK(!isSameTree(&single, NULL));

    struct TreeNode a1 = {1, NULL, NULL};
    struct TreeNode a2 = {1, NULL, NULL};
    struct TreeNode a3 = {1, NULL, NULL};
    a1.left = &a2;
    CHECK(!isSameTree(&a1, &a3));

    puts("100. Same Tree: OK");
    return 0;
}
