#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    LRUCache *c = lruCacheCreate(2);
    lruCachePut(c, 1, 1);
    lruCachePut(c, 2, 2);
    CHECK_EQ_INT(lruCacheGet(c, 1), 1);
    lruCachePut(c, 3, 3);              /* 淘汰 2 */
    CHECK_EQ_INT(lruCacheGet(c, 2), -1);
    lruCachePut(c, 4, 4);              /* 淘汰 1 */
    CHECK_EQ_INT(lruCacheGet(c, 1), -1);
    CHECK_EQ_INT(lruCacheGet(c, 3), 3);
    CHECK_EQ_INT(lruCacheGet(c, 4), 4);

    /* 容量 1：put 覆盖与淘汰 */
    LRUCache *c1 = lruCacheCreate(1);
    CHECK_EQ_INT(lruCacheGet(c1, 5), -1);
    lruCachePut(c1, 5, 50);
    CHECK_EQ_INT(lruCacheGet(c1, 5), 50);
    lruCachePut(c1, 5, 51);
    CHECK_EQ_INT(lruCacheGet(c1, 5), 51);
    lruCachePut(c1, 6, 60);
    CHECK_EQ_INT(lruCacheGet(c1, 5), -1);
    CHECK_EQ_INT(lruCacheGet(c1, 6), 60);

    /* 访问会刷新热度：先 put(1),put(2)，get(1) 后 put(3) 应淘汰 2 */
    LRUCache *c2 = lruCacheCreate(2);
    lruCachePut(c2, 1, 10);
    lruCachePut(c2, 2, 20);
    CHECK_EQ_INT(lruCacheGet(c2, 1), 10);
    lruCachePut(c2, 3, 30);
    CHECK_EQ_INT(lruCacheGet(c2, 2), -1);
    CHECK_EQ_INT(lruCacheGet(c2, 1), 10);
    CHECK_EQ_INT(lruCacheGet(c2, 3), 30);

    /* 更新已有键的值不应改变容量计数 */
    lruCachePut(c2, 1, 11);
    CHECK_EQ_INT(lruCacheGet(c2, 1), 11);
    CHECK_EQ_INT(lruCacheGet(c2, 3), 30);
    CHECK(lruCacheGet(c2, 2) == -1);
    lruCachePut(c2, 4, 40);            /* 之后 get(1)、get(3) 让 1 成为最久未用，淘汰 1 */
    CHECK_EQ_INT(lruCacheGet(c2, 1), -1);
    CHECK_EQ_INT(lruCacheGet(c2, 3), 30);
    CHECK_EQ_INT(lruCacheGet(c2, 4), 40);

    /* 顺序写满再顺序读：只剩最近写入的 cap 个 */
    LRUCache *c3 = lruCacheCreate(8);
    for (int i = 0; i < 100; i++)
        lruCachePut(c3, i, i * 3);
    for (int i = 0; i < 92; i++)
        CHECK_EQ_INT(lruCacheGet(c3, i), -1);
    for (int i = 92; i < 100; i++)
        CHECK_EQ_INT(lruCacheGet(c3, i), i * 3);

    /* 键 10000 上界 */
    LRUCache *c4 = lruCacheCreate(2);
    lruCachePut(c4, 10000, 7);
    CHECK_EQ_INT(lruCacheGet(c4, 10000), 7);

    puts("146. LRU Cache: OK");
    return 0;
}