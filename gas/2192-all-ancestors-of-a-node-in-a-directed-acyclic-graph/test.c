#include "test_util.h"

int **getAncestors(int n, int **edges, int edgesSize, int *edgesColSize,
                   int *returnSize, int **returnColumnSizes);

int main(void)
{
    int e1[9][2] = {{0, 3}, {0, 4}, {1, 3}, {2, 4}, {2, 7}, {3, 5}, {3, 6}, {3, 7}, {4, 6}};
    int *p1[9];
    for (int i = 0; i < 9; ++i) p1[i] = e1[i];
    int ec = 2, rs = 0, *rcs = NULL;
    int **a = getAncestors(8, p1, 9, &ec, &rs, &rcs);
    CHECK_EQ_INT(rs, 8);
    int cnt[8] = {0, 0, 0, 2, 2, 3, 5, 4};
    int e3[] = {0, 1};
    int e4[] = {0, 2};
    int e5[] = {0, 1, 3};
    int e6[] = {0, 1, 2, 3, 4};
    int e7[] = {0, 1, 2, 3};
    for (int i = 0; i < 8; ++i)
        CHECK_EQ_INT(rcs[i], cnt[i]);
    CHECK_INT_ARRAY(a[3], e3, 2);
    CHECK_INT_ARRAY(a[4], e4, 2);
    CHECK_INT_ARRAY(a[5], e5, 3);
    CHECK_INT_ARRAY(a[6], e6, 5);
    CHECK_INT_ARRAY(a[7], e7, 4);

    int e2[10][2] = {{0, 1}, {0, 2}, {0, 3}, {0, 4}, {1, 2}, {1, 3}, {1, 4}, {2, 3}, {2, 4}, {3, 4}};
    int *p2[10];
    for (int i = 0; i < 10; ++i) p2[i] = e2[i];
    int **b = getAncestors(5, p2, 10, &ec, &rs, &rcs);
    CHECK_EQ_INT(rs, 5);
    CHECK_EQ_INT(rcs[0], 0);
    CHECK_EQ_INT(rcs[1], 1);
    CHECK_EQ_INT(b[1][0], 0);
    int e4b[] = {0, 1, 2};
    CHECK_INT_ARRAY(b[4], e4b, 3);

    puts("2192. All Ancestors of a Node in a Directed Acyclic Graph: OK");
    return 0;
}
