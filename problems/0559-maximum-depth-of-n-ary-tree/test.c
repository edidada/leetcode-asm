#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    struct NaryNode leaf5 = {5, 0, NULL};
    struct NaryNode leaf6 = {6, 0, NULL};
    struct NaryNode *children3[] = {&leaf5, &leaf6};
    struct NaryNode node3 = {3, 2, children3};

    struct NaryNode leaf2 = {2, 0, NULL};
    struct NaryNode leaf4 = {4, 0, NULL};
    struct NaryNode *children1[] = {&node3, &leaf2, &leaf4};
    struct NaryNode root = {1, 3, children1};

    CHECK_EQ_INT(maxDepthNary(&root), 3);
    CHECK_EQ_INT(maxDepthNary(NULL), 0);
    CHECK_EQ_INT(maxDepthNary(&leaf5), 1);

    puts("559. Maximum Depth of N-ary Tree: OK");
    return 0;
}
