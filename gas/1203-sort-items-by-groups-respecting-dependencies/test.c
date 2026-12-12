#include "test_util.h"

int *sortItems(int n, int m, int *group, int groupSize, int **beforeItems,
               int beforeItemsSize, int *beforeItemsColSize, int *returnSize);

static int pos[1000];

/* 校验：是 0..n-1 的排列 + 同组项目连续 + 先后约束成立 */
static int valid(int *res, int cnt, int n, int *group, int **before, int *bc)
{
    if (cnt != n) return 0;
    for (int i = 0; i < n; i++) pos[i] = -1;
    for (int i = 0; i < n; i++) {
        if (res[i] < 0 || res[i] >= n || pos[res[i]] != -1) return 0;
        pos[res[i]] = i;
    }
    int seen[64];
    for (int i = 0; i < 64; i++) seen[i] = 0;
    for (int i = 0; i < n; i++) {
        int g = group[res[i]];
        if (g < 0 || seen[g]) continue;
        seen[g] = 1;
        int j = i + 1;
        while (j < n && group[res[j]] == g) j++;
        for (int k = j; k < n; k++)
            if (group[res[k]] == g) return 0;
    }
    for (int i = 0; i < n; i++)
        for (int k = 0; k < bc[i]; k++)
            if (pos[before[i][k]] > pos[i]) return 0;
    return 1;
}

int main(void)
{
    /* 组 0 = {3,4,6}，组内 6->3->4；组 1 = {2,5}，5->2；其余项目各自成组 */
    int g1[8] = {-1, -1, 1, 0, 0, 1, 0, -1};
    int b0[1] = {0}, b1[1] = {0}, b2[1] = {5}, b3[1] = {6};
    int b4[1] = {3}, b5[1] = {0}, b6[1] = {0}, b7[1] = {0};
    int *before1[8] = {b0, b1, b2, b3, b4, b5, b6, b7};
    int bc1[8] = {0, 0, 1, 1, 1, 0, 0, 0};
    int n1 = 0;
    int *r1 = sortItems(8, 2, g1, 8, before1, 8, bc1, &n1);
    CHECK(valid(r1, n1, 8, g1, before1, bc1));

    /* 跨组依赖：组 1 的 2 依赖组 0 的 4，组 0 必须排在组 1 之前 */
    int b2b[1] = {4};
    int *before2[8] = {b0, b1, b2b, b3, b4, b5, b6, b7};
    int n2 = 0;
    int *r2 = sortItems(8, 2, g1, 8, before2, 8, bc1, &n2);
    CHECK(valid(r2, n2, 8, g1, before2, bc1));

    /* 组内环 3<->4 -> 无解 */
    int c3[1] = {4}, c4[1] = {3};
    int *before3[8] = {b0, b1, b2, c3, c4, b5, b6, b7};
    int n3 = 0;
    int *r3 = sortItems(8, 2, g1, 8, before3, 8, bc1, &n3);
    (void)r3;
    CHECK_EQ_INT(n3, 0);

    /* 单项目，无组 */
    int g4[1] = {-1};
    int d0[1] = {0};
    int *before4[1] = {d0};
    int bc4[1] = {0};
    int n4 = 0;
    int *r4 = sortItems(1, 0, g4, 1, before4, 1, bc4, &n4);
    CHECK_EQ_INT(n4, 1);
    CHECK_EQ_INT(r4[0], 0);
    puts("1203. Sort Items by Groups Respecting Dependencies: OK");
    return 0;
}