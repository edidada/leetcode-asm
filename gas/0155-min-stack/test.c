#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    MinStack *s = minStackCreate();
    minStackPush(s, -2);
    minStackPush(s, 0);
    minStackPush(s, -3);
    CHECK_EQ_INT(minStackGetMin(s), -3);
    minStackPop(s);
    CHECK_EQ_INT(minStackTop(s), 0);
    CHECK_EQ_INT(minStackGetMin(s), -2);

    MinStack *t = minStackCreate();
    minStackPush(t, 5);
    CHECK_EQ_INT(minStackTop(t), 5);
    CHECK_EQ_INT(minStackGetMin(t), 5);
    minStackPush(t, 3);
    minStackPush(t, 3);
    CHECK_EQ_INT(minStackGetMin(t), 3);
    minStackPop(t);
    CHECK_EQ_INT(minStackGetMin(t), 3);
    minStackPop(t);
    CHECK_EQ_INT(minStackGetMin(t), 5);
    CHECK_EQ_INT(minStackTop(t), 5);

    puts("155. Min Stack: OK");
    return 0;
}
