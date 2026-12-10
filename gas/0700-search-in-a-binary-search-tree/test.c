#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    struct TreeNode n1 = {1, NULL, NULL};
    struct TreeNode n3 = {3, NULL, NULL};
    struct TreeNode n7 = {7, NULL, NULL};
    struct TreeNode n2 = {2, &n1, &n3};
    struct TreeNode root = {4, &n2, &n7};

    struct TreeNode *found = searchBST(&root, 2);
    CHECK(found == &n2);

    found = searchBST(&root, 7);
    CHECK(found == &n7);

    CHECK(searchBST(&root, 5) == NULL);
    CHECK(searchBST(NULL, 1) == NULL);

    found = searchBST(&root, 4);
    CHECK(found == &root);

    puts("700. Search in a Binary Search Tree: OK");
    return 0;
}
