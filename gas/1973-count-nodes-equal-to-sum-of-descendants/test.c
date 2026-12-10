#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

struct TreeNode {
    int val;
    struct TreeNode *left;
    struct TreeNode *right;
};

int equalToDescendants(struct TreeNode *root);

int main(void)
{
    struct TreeNode t1l = {3, NULL, NULL};
    struct TreeNode t1r = {5, NULL, NULL};
    struct TreeNode t1 = {8, &t1l, &t1r};
    CHECK_EQ_INT(equalToDescendants(&t1), 1);

    struct TreeNode t2l = {0, NULL, NULL};
    struct TreeNode t2r = {0, NULL, NULL};
    struct TreeNode t2 = {0, &t2l, &t2r};
    CHECK_EQ_INT(equalToDescendants(&t2), 3);

    struct TreeNode t3 = {5, NULL, NULL};
    CHECK_EQ_INT(equalToDescendants(&t3), 0);

    struct TreeNode t4l = {2, NULL, NULL};
    struct TreeNode t4r = {4, NULL, NULL};
    struct TreeNode t4 = {6, &t4l, &t4r};
    CHECK_EQ_INT(equalToDescendants(&t4), 1);

    struct TreeNode t5 = {0, NULL, NULL};
    CHECK_EQ_INT(equalToDescendants(&t5), 1);

    struct TreeNode t6a = {1, NULL, NULL};
    struct TreeNode t6b = {2, NULL, NULL};
    struct TreeNode t6c = {3, &t6a, &t6b};
    struct TreeNode t6 = {6, &t6c, NULL};
    CHECK_EQ_INT(equalToDescendants(&t6), 2);

    puts("1973. Count Nodes Equal to Sum of Descendants: OK");
    return 0;
}
