#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    MyHashMap *m = myHashMapCreate();
    myHashMapPut(m, 1, 1);
    myHashMapPut(m, 2, 2);
    CHECK_EQ_INT(myHashMapGet(m, 1), 1);
    CHECK_EQ_INT(myHashMapGet(m, 3), -1);
    myHashMapPut(m, 2, 1);
    CHECK_EQ_INT(myHashMapGet(m, 2), 1);
    myHashMapRemove(m, 2);
    CHECK_EQ_INT(myHashMapGet(m, 2), -1);
    CHECK_EQ_INT(myHashMapGet(m, 1), 1);

    /* 边界键与负值 */
    myHashMapPut(m, 0, -7);
    myHashMapPut(m, 1000000, 42);
    CHECK_EQ_INT(myHashMapGet(m, 0), -7);
    CHECK_EQ_INT(myHashMapGet(m, 1000000), 42);
    CHECK_EQ_INT(myHashMapGet(m, 999999), -1);
    myHashMapPut(m, 1000000, 43);
    CHECK_EQ_INT(myHashMapGet(m, 1000000), 43);
    myHashMapRemove(m, 0);
    CHECK_EQ_INT(myHashMapGet(m, 0), -1);
    /* 重复删除 */
    myHashMapRemove(m, 0);
    CHECK_EQ_INT(myHashMapGet(m, 1000000), 43);

    puts("706. Design HashMap: OK");
    return 0;
}