#include "leetcode.h"
#include "test_util.h"

int leafSimilar(struct TreeNode *root1, struct TreeNode *root2);

int main(void)
{
    struct TreeNode t1_7 = {7, NULL, NULL};
    struct TreeNode t1_4 = {4, NULL, NULL};
    struct TreeNode t1_6 = {6, NULL, NULL};
    struct TreeNode t1_2 = {2, &t1_7, &t1_4};
    struct TreeNode t1_9 = {9, NULL, NULL};
    struct TreeNode t1_8 = {8, NULL, NULL};
    struct TreeNode t1_5 = {5, &t1_6, &t1_2};
    struct TreeNode t1_1 = {1, &t1_9, &t1_8};
    struct TreeNode t1_3 = {3, &t1_5, &t1_1};

    struct TreeNode t2_6 = {6, NULL, NULL};
    struct TreeNode t2_7 = {7, NULL, NULL};
    struct TreeNode t2_9 = {9, NULL, NULL};
    struct TreeNode t2_8 = {8, NULL, NULL};
    struct TreeNode t2_2 = {2, &t2_9, &t2_8};
    struct TreeNode t2_4 = {4, NULL, NULL};
    struct TreeNode t2_5 = {5, &t2_6, &t2_7};
    struct TreeNode t2_1 = {1, &t2_4, &t2_2};
    struct TreeNode t2_3 = {3, &t2_5, &t2_1};

    CHECK(leafSimilar(&t1_3, &t2_3) != 0);

    struct TreeNode x1 = {1, NULL, NULL};
    struct TreeNode x2 = {2, NULL, NULL};
    CHECK(leafSimilar(&x1, &x2) == 0);

    struct TreeNode y1 = {1, NULL, NULL};
    struct TreeNode y2 = {1, NULL, NULL};
    y2.left = &x2;
    CHECK(leafSimilar(&y1, &y2) == 0);
    CHECK(leafSimilar(&y1, &y1) != 0);

    puts("872. Leaf-Similar Trees: OK");
    return 0;
}
