#include "leetcode.h"
#include "test_util.h"

int sumEvenGrandparent(struct TreeNode *root);

int main(void)
{
    struct TreeNode n1 = {6, NULL, NULL};
    struct TreeNode n2 = {7, NULL, NULL};
    struct TreeNode n3 = {8, NULL, NULL};
    struct TreeNode n4 = {2, NULL, NULL};
    struct TreeNode n5 = {7, NULL, NULL};
    struct TreeNode n6 = {1, NULL, NULL};
    struct TreeNode n7 = {3, NULL, NULL};
    struct TreeNode n8 = {9, NULL, NULL};
    struct TreeNode n9 = {1, NULL, NULL};
    struct TreeNode n10 = {4, NULL, NULL};
    struct TreeNode n11 = {5, NULL, NULL};
    n1.left = &n2;
    n1.right = &n3;
    n2.left = &n4;
    n2.right = &n5;
    n3.left = &n6;
    n3.right = &n7;
    n4.left = &n8;
    n5.left = &n9;
    n5.right = &n10;
    n6.right = &n11;
    CHECK_EQ_INT(sumEvenGrandparent(&n1), 18);

    struct TreeNode m1 = {1, NULL, NULL};
    CHECK_EQ_INT(sumEvenGrandparent(&m1), 0);

    struct TreeNode k1 = {2, NULL, NULL};
    struct TreeNode k2 = {3, NULL, NULL};
    struct TreeNode k3 = {4, NULL, NULL};
    k1.left = &k2;
    k2.left = &k3;
    CHECK_EQ_INT(sumEvenGrandparent(&k1), 4);
    puts("1315. Sum of Nodes with Even-Valued Grandparent: OK");
    return 0;
}