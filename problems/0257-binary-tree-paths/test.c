#include "leetcode.h"
#include "test_util.h"

char **binaryTreePaths(struct TreeNode *root, int *returnSize);

int main(void)
{
    struct TreeNode t5 = {5, NULL, NULL};
    struct TreeNode t2 = {2, NULL, &t5};
    struct TreeNode t3 = {3, NULL, NULL};
    struct TreeNode t1 = {1, &t2, &t3};
    int sz = 0;
    char **r = binaryTreePaths(&t1, &sz);
    CHECK_EQ_INT(sz, 2);
    CHECK_STR_EQ(r[0], "1->2->5");
    CHECK_STR_EQ(r[1], "1->3");

    struct TreeNode single = {7, NULL, NULL};
    int sz2 = 0;
    char **r2 = binaryTreePaths(&single, &sz2);
    CHECK_EQ_INT(sz2, 1);
    CHECK_STR_EQ(r2[0], "7");

    int sz3 = 99;
    binaryTreePaths(NULL, &sz3);
    CHECK_EQ_INT(sz3, 0);

    puts("257. Binary Tree Paths: OK");
    return 0;
}
