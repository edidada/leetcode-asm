#include "leetcode.h"
#include "test_util.h"

char **binaryTreePaths(struct TreeNode *root, int *returnSize);

int main(void)
{
    struct TreeNode n5 = {5, NULL, NULL};
    struct TreeNode n2 = {2, NULL, &n5};
    struct TreeNode n3 = {3, NULL, NULL};
    struct TreeNode n1 = {1, &n2, &n3};
    int n = 0;
    char **r = binaryTreePaths(&n1, &n);
    CHECK_EQ_INT(n, 2);
    CHECK_STR_EQ(r[0], "1->2->5");
    CHECK_STR_EQ(r[1], "1->3");

    struct TreeNode s = {7, NULL, NULL};
    int n2 = 0;
    char **r2 = binaryTreePaths(&s, &n2);
    CHECK_EQ_INT(n2, 1);
    CHECK_STR_EQ(r2[0], "7");

    int n3 = 99;
    binaryTreePaths(NULL, &n3);
    CHECK_EQ_INT(n3, 0);

    puts("257. Binary Tree Paths: OK");
    return 0;
}
