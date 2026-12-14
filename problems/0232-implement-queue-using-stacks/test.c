#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    MyQueue *q = myQueueCreate();
    CHECK_EQ_INT(myQueueEmpty(q), 1);
    myQueuePush(q, 1);
    myQueuePush(q, 2);
    CHECK_EQ_INT(myQueueEmpty(q), 0);
    CHECK_EQ_INT(myQueuePeek(q), 1);
    CHECK_EQ_INT(myQueuePop(q), 1);
    CHECK_EQ_INT(myQueueEmpty(q), 0);
    CHECK_EQ_INT(myQueuePop(q), 2);
    CHECK_EQ_INT(myQueueEmpty(q), 1);

    myQueuePush(q, 3);
    myQueuePush(q, 4);
    myQueuePush(q, 5);
    CHECK_EQ_INT(myQueuePeek(q), 3);
    CHECK_EQ_INT(myQueuePop(q), 3);
    myQueuePush(q, 6);
    CHECK_EQ_INT(myQueuePop(q), 4);
    CHECK_EQ_INT(myQueuePeek(q), 5);
    CHECK_EQ_INT(myQueuePop(q), 5);
    CHECK_EQ_INT(myQueuePop(q), 6);
    CHECK_EQ_INT(myQueueEmpty(q), 1);

    puts("232. Implement Queue using Stacks: OK");
    return 0;
}
