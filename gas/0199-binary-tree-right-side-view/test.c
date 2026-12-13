#include "leetcode.h"
#include "test_util.h"

int *rightSideView(struct TreeNode *root, int *returnSize);

int main(void)
{
    struct TreeNode n4 = {4, NULL, NULL};
    struct TreeNode n5 = {5, NULL, NULL};
    struct TreeNode n2 = {2, NULL, &n5};
    struct TreeNode n3 = {3, NULL, &n4};
    struct TreeNode n1 = {1, &n2, &n3};
    int n = 0;
    int *r = rightSideView(&n1, &n);
    CHECK_EQ_INT(n, 3);
    int ea[] = {1, 3, 4};
    CHECK_INT_ARRAY(r, ea, 3);

    struct TreeNode m3 = {3, NULL, NULL};
    struct TreeNode m1 = {1, NULL, &m3};
    int n2c = 0;
    int *r2 = rightSideView(&m1, &n2c);
    CHECK_EQ_INT(n2c, 2);
    int eb[] = {1, 3};
    CHECK_INT_ARRAY(r2, eb, 2);

    int nz = 7;
    rightSideView(NULL, &nz);
    CHECK_EQ_INT(nz, 0);

    puts("199. Binary Tree Right Side View: OK");
    return 0;
}