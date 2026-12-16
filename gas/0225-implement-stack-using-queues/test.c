#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    MyStack *s = myStackCreate();
    CHECK_EQ_INT(myStackEmpty(s), 1);
    myStackPush(s, 1);
    myStackPush(s, 2);
    CHECK_EQ_INT(myStackTop(s), 2);
    CHECK_EQ_INT(myStackTop(s), 2);
    CHECK_EQ_INT(myStackEmpty(s), 0);
    CHECK_EQ_INT(myStackPop(s), 2);
    CHECK_EQ_INT(myStackTop(s), 1);
    CHECK_EQ_INT(myStackPop(s), 1);
    CHECK_EQ_INT(myStackEmpty(s), 1);

    /* 交错操作：1,2,3 pop 3, push 4, pop 4, pop 2 */
    myStackPush(s, 1);
    myStackPush(s, 2);
    myStackPush(s, 3);
    CHECK_EQ_INT(myStackPop(s), 3);
    myStackPush(s, 4);
    CHECK_EQ_INT(myStackPop(s), 4);
    CHECK_EQ_INT(myStackPop(s), 2);
    CHECK_EQ_INT(myStackPop(s), 1);
    CHECK_EQ_INT(myStackEmpty(s), 1);

    /* 大量交错操作触发 head 回绕 */
    for (int r = 0; r < 4000; r++) {
        myStackPush(s, r);
        if (r % 2 == 0)
            CHECK_EQ_INT(myStackPop(s), r);
    }
    for (int r = 3999; r >= 0; r -= 2)
        CHECK_EQ_INT(myStackPop(s), r);
    CHECK_EQ_INT(myStackEmpty(s), 1);

    puts("225. Implement Stack using Queues: OK");
    return 0;
}