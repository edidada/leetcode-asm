#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int nums[] = {1, 2, 3, 3, 3};
    PickIndex *p = pickIndexCreate(nums, 5);
    CHECK_EQ_INT(pickIndexPick(p, 1), 0);
    CHECK_EQ_INT(pickIndexPick(p, 2), 1);
    int seen[5] = {0, 0, 0, 0, 0};
    for (int i = 0; i < 3000; i++) {
        int r = pickIndexPick(p, 3);
        CHECK(r == 2 || r == 3 || r == 4);
        seen[r]++;
    }
    CHECK(seen[2] > 700 && seen[3] > 700 && seen[4] > 700);

    /* 目标不存在返回 -1 */
    CHECK_EQ_INT(pickIndexPick(p, 9), -1);

    /* 单元素 */
    int one[] = {7};
    PickIndex *p2 = pickIndexCreate(one, 1);
    for (int i = 0; i < 20; i++)
        CHECK_EQ_INT(pickIndexPick(p2, 7), 0);

    puts("398. Random Pick Index: OK");
    return 0;
}