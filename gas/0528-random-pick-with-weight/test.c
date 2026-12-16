#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int w1[] = {1};
    PickWeight *p1 = pickWeightCreate(w1, 1);
    for (int i = 0; i < 50; i++)
        CHECK_EQ_INT(pickWeightPickIndex(p1), 0);

    /* 权重 1:3，统计比例应大致 1:3 */
    int w2[] = {1, 3};
    PickWeight *p2 = pickWeightCreate(w2, 2);
    int c0 = 0, c1 = 0;
    for (int i = 0; i < 4000; i++) {
        int r = pickWeightPickIndex(p2);
        CHECK(r == 0 || r == 1);
        if (r == 0) c0++; else c1++;
    }
    CHECK(c0 > 600 && c0 < 1400);
    CHECK(c1 > 2600 && c1 < 3400);

    /* 权重 1,1,1 三者都应被取到 */
    int w3[] = {1, 1, 1};
    PickWeight *p3 = pickWeightCreate(w3, 3);
    int seen[3] = {0, 0, 0};
    for (int i = 0; i < 3000; i++) {
        int r = pickWeightPickIndex(p3);
        CHECK(r >= 0 && r < 3);
        seen[r]++;
    }
    for (int i = 0; i < 3; i++)
        CHECK(seen[i] > 700);

    /* 大权重：前缀和需用 int 也能装下 10^9 */
    int w4[] = {1000000000, 1};
    PickWeight *p4 = pickWeightCreate(w4, 2);
    int big0 = 0;
    for (int i = 0; i < 100; i++)
        if (pickWeightPickIndex(p4) == 0) big0++;
    CHECK(big0 == 100);

    puts("528. Random Pick with Weight: OK");
    return 0;
}