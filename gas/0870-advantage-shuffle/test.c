#include "test_util.h"

int *advantageCount(int *nums1, int nums1Size, int *nums2, int nums2Size, int *returnSize);

static void check(int *n1, int n, int *n2, int expwins)
{
    int cnt = 0;
    int *res = advantageCount(n1, n, n2, n, &cnt);
    CHECK_EQ_INT(cnt, n);
    /* 必须是 nums1 的一个排列 */
    int used[8] = {0};
    for (int i = 0; i < n; i++) {
        int found = 0;
        for (int j = 0; j < n; j++)
            if (!used[j] && res[i] == n1[j]) { used[j] = 1; found = 1; break; }
        CHECK_EQ_INT(found, 1);
    }
    int wins = 0;
    for (int i = 0; i < n; i++) if (res[i] > n2[i]) wins++;
    CHECK_EQ_INT(wins, expwins);
}

int main(void)
{
    int a1[4] = {2, 7, 11, 15}, a2[4] = {1, 10, 4, 11};
    check(a1, 4, a2, 4);
    int b1[4] = {12, 24, 8, 32}, b2[4] = {13, 25, 32, 11};
    check(b1, 4, b2, 3);
    puts("870. Advantage Shuffle: OK");
    return 0;
}