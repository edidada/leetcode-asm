#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    struct TreeNode n2 = {2, NULL, NULL};
    struct TreeNode n3 = {3, NULL, NULL};
    struct TreeNode n1 = {1, &n2, &n3};
    int v1[] = {1, 3, 2};
    int v2[] = {1, 2, 3};
    int rs = -1;

    int *r1 = flipMatchVoyage(&n1, v1, 3, &rs);
    CHECK_EQ_INT(rs, 1);
    CHECK_EQ_INT(r1[0], 1);

    int *r2 = flipMatchVoyage(&n1, v2, 3, &rs);
    CHECK_EQ_INT(rs, 0);
    (void)r2;

    struct TreeNode m3 = {3, NULL, NULL};
    struct TreeNode m2 = {2, NULL, NULL};
    struct TreeNode m1 = {1, &m2, &m3};
    int v3[] = {1, 2, 3};
    int *r3 = flipMatchVoyage(&m1, v3, 3, &rs);
    CHECK_EQ_INT(rs, 0);
    (void)r3;

    printf("971 ok\n");
    puts("971. Flip Binary Tree To Match Preorder Traversal: OK");
    return 0;
}