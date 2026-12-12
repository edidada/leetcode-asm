#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

struct TreeNode {
    int val;
    struct TreeNode *left;
    struct TreeNode *right;
};

int kthLargestPerfectSubtree(struct TreeNode *root, int k);

int main(void)
{
    /* 1 的孩子是 2、3（叶子），整体大小 3 */
    struct TreeNode n1 = {1, 0, 0};
    struct TreeNode n2 = {2, 0, 0};
    struct TreeNode n3 = {3, 0, 0};
    n1.left = &n2;
    n1.right = &n3;

    CHECK_EQ_INT(kthLargestPerfectSubtree(&n1, 1), 3);
    CHECK_EQ_INT(kthLargestPerfectSubtree(&n1, 2), 1);
    CHECK_EQ_INT(kthLargestPerfectSubtree(&n1, 3), 1);
    CHECK_EQ_INT(kthLargestPerfectSubtree(&n1, 4), -1);

    /* 满二叉树：大小 7，两个大小 3 的子树，4 个叶子 */
    struct TreeNode f1 = {1, 0, 0};
    struct TreeNode f2 = {2, 0, 0};
    struct TreeNode f3 = {3, 0, 0};
    struct TreeNode f4 = {4, 0, 0};
    struct TreeNode f5 = {5, 0, 0};
    struct TreeNode f6 = {6, 0, 0};
    struct TreeNode f7 = {7, 0, 0};
    f1.left = &f2;
    f1.right = &f3;
    f2.left = &f4;
    f2.right = &f5;
    f3.left = &f6;
    f3.right = &f7;

    CHECK_EQ_INT(kthLargestPerfectSubtree(&f1, 1), 7);
    CHECK_EQ_INT(kthLargestPerfectSubtree(&f1, 2), 3);
    CHECK_EQ_INT(kthLargestPerfectSubtree(&f1, 3), 3);
    CHECK_EQ_INT(kthLargestPerfectSubtree(&f1, 4), 1);
    CHECK_EQ_INT(kthLargestPerfectSubtree(&f1, 6), 1);
    CHECK_EQ_INT(kthLargestPerfectSubtree(&f1, 8), -1);

    /* 非完美树：左子树大小 3，右孩子是叶子 */
    struct TreeNode u1 = {1, 0, 0};
    struct TreeNode u2 = {2, 0, 0};
    struct TreeNode u3 = {3, 0, 0};
    struct TreeNode u4 = {4, 0, 0};
    struct TreeNode u5 = {5, 0, 0};
    u1.left = &u2;
    u1.right = &u3;
    u2.left = &u4;
    u2.right = &u5;

    CHECK_EQ_INT(kthLargestPerfectSubtree(&u1, 1), 3);
    CHECK_EQ_INT(kthLargestPerfectSubtree(&u1, 4), 1);
    CHECK_EQ_INT(kthLargestPerfectSubtree(&u1, 5), -1);

    /* 单结点 */
    struct TreeNode s1 = {1, 0, 0};
    CHECK_EQ_INT(kthLargestPerfectSubtree(&s1, 1), 1);
    CHECK_EQ_INT(kthLargestPerfectSubtree(&s1, 2), -1);

    puts("3319. K-th Largest Perfect Subtree Size in Binary Tree: OK");
    return 0;
}
