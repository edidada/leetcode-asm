#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    MyHashSet *s = myHashSetCreate();
    myHashSetAdd(s, 1);
    myHashSetAdd(s, 2);
    CHECK_EQ_INT(myHashSetContains(s, 1), 1);
    CHECK_EQ_INT(myHashSetContains(s, 3), 0);
    myHashSetAdd(s, 2);
    CHECK_EQ_INT(myHashSetContains(s, 2), 1);
    myHashSetRemove(s, 2);
    CHECK_EQ_INT(myHashSetContains(s, 2), 0);
    CHECK_EQ_INT(myHashSetContains(s, 1), 1);

    /* 边界值 0 与 1000000，以及同字节内不同位 */
    myHashSetAdd(s, 0);
    myHashSetAdd(s, 7);
    myHashSetAdd(s, 8);
    myHashSetAdd(s, 1000000);
    CHECK_EQ_INT(myHashSetContains(s, 0), 1);
    CHECK_EQ_INT(myHashSetContains(s, 7), 1);
    CHECK_EQ_INT(myHashSetContains(s, 8), 1);
    CHECK_EQ_INT(myHashSetContains(s, 1000000), 1);
    CHECK_EQ_INT(myHashSetContains(s, 999999), 0);
    myHashSetRemove(s, 7);
    CHECK_EQ_INT(myHashSetContains(s, 7), 0);
    CHECK_EQ_INT(myHashSetContains(s, 0), 1);
    CHECK_EQ_INT(myHashSetContains(s, 8), 1);
    myHashSetRemove(s, 1000000);
    CHECK_EQ_INT(myHashSetContains(s, 1000000), 0);
    /* 重复删除不崩溃 */
    myHashSetRemove(s, 1000000);
    myHashSetRemove(s, 12345);

    puts("705. Design HashSet: OK");
    return 0;
}