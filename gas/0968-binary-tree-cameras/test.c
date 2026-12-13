#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    struct TreeNode c = {4, NULL, NULL};
    struct TreeNode b = {3, NULL, &c};
    struct TreeNode a = {2, NULL, &b};
    struct TreeNode r = {1, &a, NULL};
    CHECK_EQ_INT(minCameraCover(&r), 2);

    struct TreeNode s = {1, NULL, NULL};
    CHECK_EQ_INT(minCameraCover(&s), 1);

    struct TreeNode g = {3, NULL, NULL};
    struct TreeNode f = {2, NULL, NULL};
    struct TreeNode e = {1, &f, &g};
    CHECK_EQ_INT(minCameraCover(&e), 1);
    puts("968. Binary Tree Cameras: OK");
    return 0;
}