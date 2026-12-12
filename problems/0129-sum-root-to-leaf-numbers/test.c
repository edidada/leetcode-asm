#include "leetcode.h"
#include "test_util.h"

int sumNumbers(struct TreeNode *root);

int main(void)
{
    struct TreeNode a = {2, NULL, NULL};
    struct TreeNode b = {3, NULL, NULL};
    struct TreeNode r = {1, &a, &b};
    CHECK_EQ_INT(sumNumbers(&r), 25);

    struct TreeNode e = {0, NULL, NULL};
    struct TreeNode d = {1, NULL, NULL};
    struct TreeNode c = {5, NULL, NULL};
    struct TreeNode nine = {9, &c, &d};
    struct TreeNode four = {4, &nine, &e};
    CHECK_EQ_INT(sumNumbers(&four), 1026);

    struct TreeNode solo = {7, NULL, NULL};
    CHECK_EQ_INT(sumNumbers(&solo), 7);

    puts("129. Sum Root to Leaf Numbers: OK");
    return 0;
}