#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int enc[] = {3, 8, 0, 9, 2, 5};
    RLEIterator *it = rleIteratorCreate(enc, 6);
    CHECK_EQ_INT(rleIteratorNext(it, 2), 8);
    CHECK_EQ_INT(rleIteratorNext(it, 1), 8);
    CHECK_EQ_INT(rleIteratorNext(it, 1), 5);
    CHECK_EQ_INT(rleIteratorNext(it, 2), -1);
    CHECK_EQ_INT(rleIteratorNext(it, 0), -1);

    /* 第一次调用就跨过 0 长度段 */
    int enc2[] = {0, 1, 2, 7};
    RLEIterator *it2 = rleIteratorCreate(enc2, 4);
    CHECK_EQ_INT(rleIteratorNext(it2, 1), 7);
    CHECK_EQ_INT(rleIteratorNext(it2, 1), 7);
    CHECK_EQ_INT(rleIteratorNext(it2, 1), -1);

    /* 大计数 */
    int enc3[] = {1000000000, 5};
    RLEIterator *it3 = rleIteratorCreate(enc3, 2);
    CHECK_EQ_INT(rleIteratorNext(it3, 999999999), 5);
    CHECK_EQ_INT(rleIteratorNext(it3, 1), 5);
    CHECK_EQ_INT(rleIteratorNext(it3, 1), -1);

    /* 空编码数组 */
    RLEIterator *it4 = rleIteratorCreate(enc3, 0);
    CHECK_EQ_INT(rleIteratorNext(it4, 1), -1);

    puts("900. RLE Iterator: OK");
    return 0;
}