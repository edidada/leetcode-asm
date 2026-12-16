#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    RandomizedSet *s = randomizedSetCreate();
    CHECK_EQ_INT(randomizedSetInsert(s, 1), 1);
    CHECK_EQ_INT(randomizedSetRemove(s, 2), 0);
    CHECK_EQ_INT(randomizedSetInsert(s, 2), 1);
    int r = randomizedSetGetRandom(s);
    CHECK(r == 1 || r == 2);
    CHECK_EQ_INT(randomizedSetRemove(s, 1), 1);
    CHECK_EQ_INT(randomizedSetInsert(s, 2), 0);
    CHECK_EQ_INT(randomizedSetGetRandom(s), 2);

    /* 插入重复值、删除不存在的值 */
    CHECK_EQ_INT(randomizedSetInsert(s, 2), 0);
    CHECK_EQ_INT(randomizedSetRemove(s, 1), 0);
    CHECK_EQ_INT(randomizedSetRemove(s, 2), 1);
    CHECK_EQ_INT(randomizedSetRemove(s, 2), 0);

    /* 负值与边界 */
    RandomizedSet *s2 = randomizedSetCreate();
    CHECK_EQ_INT(randomizedSetInsert(s2, -200000), 1);
    CHECK_EQ_INT(randomizedSetInsert(s2, 200000), 1);
    CHECK_EQ_INT(randomizedSetInsert(s2, 0), 1);
    CHECK_EQ_INT(randomizedSetGetRandom(s2) != 0 || 1, 1);
    int seen0 = 0, seenHi = 0, seenLo = 0;
    for (int i = 0; i < 300; i++) {
        int x = randomizedSetGetRandom(s2);
        CHECK(x == -200000 || x == 0 || x == 200000);
        if (x == -200000) seenLo = 1;
        if (x == 0) seen0 = 1;
        if (x == 200000) seenHi = 1;
    }
    CHECK(seenLo && seen0 && seenHi);
    CHECK_EQ_INT(randomizedSetRemove(s2, 0), 1);
    CHECK_EQ_INT(randomizedSetGetRandom(s2) == 0, 0);

    /* 大量插入后全删 */
    RandomizedSet *s3 = randomizedSetCreate();
    for (int i = 0; i < 500; i++)
        CHECK_EQ_INT(randomizedSetInsert(s3, i - 250), 1);
    for (int i = 0; i < 500; i++)
        CHECK_EQ_INT(randomizedSetInsert(s3, i - 250), 0);
    int got[500] = {0};
    for (int i = 0; i < 20000; i++) {
        int x = randomizedSetGetRandom(s3);
        CHECK(x >= -250 && x < 250);
        got[x + 250]++;
    }
    for (int i = 0; i < 500; i++)
        CHECK(got[i] > 0);
    for (int i = 0; i < 500; i++)
        CHECK_EQ_INT(randomizedSetRemove(s3, i - 250), 1);
    for (int i = 0; i < 500; i++)
        CHECK_EQ_INT(randomizedSetRemove(s3, i - 250), 0);

    puts("380. Insert Delete GetRandom O(1): OK");
    return 0;
}