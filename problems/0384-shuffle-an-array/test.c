#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int nums[] = {1, 2, 3, 4, 5, 6};
    ShuffleSolution *s = shuffleCreate(nums, 6);

    int rs = 0;
    int *r = shuffleReset(s, &rs);
    CHECK_EQ_INT(rs, 6);
    for (int i = 0; i < 6; i++)
        CHECK_EQ_INT(r[i], i + 1);

    /* shuffle 后仍是 1..6 的排列 */
    int *sh = shuffleShuffle(s, &rs);
    CHECK_EQ_INT(rs, 6);
    int cnt[7] = {0};
    for (int i = 0; i < 6; i++) {
        CHECK(sh[i] >= 1 && sh[i] <= 6);
        cnt[sh[i]]++;
    }
    for (int v = 1; v <= 6; v++)
        CHECK_EQ_INT(cnt[v], 1);

    /* reset 还原原序 */
    int *rr = shuffleReset(s, &rs);
    for (int i = 0; i < 6; i++)
        CHECK_EQ_INT(rr[i], i + 1);

    /* 反复 shuffle 多次，每次都应是排列且整体不恒等 */
    int diff = 0;
    for (int k = 0; k < 20; k++) {
        int *a = shuffleShuffle(s, &rs);
        int seen[7] = {0};
        for (int i = 0; i < 6; i++) {
            CHECK(a[i] >= 1 && a[i] <= 6);
            seen[a[i]]++;
        }
        for (int v = 1; v <= 6; v++)
            CHECK_EQ_INT(seen[v], 1);
        if (a[0] != 1)
            diff++;
    }
    CHECK(diff > 0);

    /* 单元素 */
    int one[] = {9};
    ShuffleSolution *s2 = shuffleCreate(one, 1);
    int *p = shuffleShuffle(s2, &rs);
    CHECK_EQ_INT(rs, 1);
    CHECK_EQ_INT(p[0], 9);
    int *q = shuffleReset(s2, &rs);
    CHECK_EQ_INT(q[0], 9);

    puts("384. Shuffle an Array: OK");
    return 0;
}