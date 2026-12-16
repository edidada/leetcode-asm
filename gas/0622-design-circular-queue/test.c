#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    MyCircularQueue *q = myCircularQueueCreate(3);
    CHECK_EQ_INT(myCircularQueueEnQueue(q, 1), 1);
    CHECK_EQ_INT(myCircularQueueEnQueue(q, 2), 1);
    CHECK_EQ_INT(myCircularQueueEnQueue(q, 3), 1);
    CHECK_EQ_INT(myCircularQueueEnQueue(q, 4), 0);
    CHECK_EQ_INT(myCircularQueueRear(q), 3);
    CHECK_EQ_INT(myCircularQueueIsFull(q), 1);
    CHECK_EQ_INT(myCircularQueueDeQueue(q), 1);
    CHECK_EQ_INT(myCircularQueueEnQueue(q, 4), 1);
    CHECK_EQ_INT(myCircularQueueRear(q), 4);
    CHECK_EQ_INT(myCircularQueueFront(q), 2);
    CHECK_EQ_INT(myCircularQueueIsEmpty(q), 0);
    CHECK_EQ_INT(myCircularQueueDeQueue(q), 1);
    CHECK_EQ_INT(myCircularQueueDeQueue(q), 1);
    CHECK_EQ_INT(myCircularQueueDeQueue(q), 1);
    CHECK_EQ_INT(myCircularQueueIsEmpty(q), 1);
    CHECK_EQ_INT(myCircularQueueFront(q), -1);
    CHECK_EQ_INT(myCircularQueueRear(q), -1);
    CHECK_EQ_INT(myCircularQueueDeQueue(q), 0);

    /* k = 1：反复入队出队并回绕 */
    MyCircularQueue *q1 = myCircularQueueCreate(1);
    CHECK_EQ_INT(myCircularQueueEnQueue(q1, 7), 1);
    CHECK_EQ_INT(myCircularQueueEnQueue(q1, 8), 0);
    CHECK_EQ_INT(myCircularQueueFront(q1), 7);
    CHECK_EQ_INT(myCircularQueueRear(q1), 7);
    CHECK_EQ_INT(myCircularQueueDeQueue(q1), 1);
    CHECK_EQ_INT(myCircularQueueEnQueue(q1, 9), 1);
    CHECK_EQ_INT(myCircularQueueFront(q1), 9);
    CHECK_EQ_INT(myCircularQueueRear(q1), 9);

    /* 多次回绕 */
    MyCircularQueue *q2 = myCircularQueueCreate(4);
    int expect[4] = {2, 3, 4, 6};
    for (int i = 1; i <= 4; i++)
        CHECK_EQ_INT(myCircularQueueEnQueue(q2, i), 1);
    CHECK_EQ_INT(myCircularQueueEnQueue(q2, 5), 0);
    CHECK_EQ_INT(myCircularQueueDeQueue(q2), 1);
    CHECK_EQ_INT(myCircularQueueEnQueue(q2, 6), 1);
    for (int i = 0; i < 4; i++) {
        CHECK_EQ_INT(myCircularQueueFront(q2), expect[i]);
        CHECK_EQ_INT(myCircularQueueDeQueue(q2), 1);
    }
    CHECK_EQ_INT(myCircularQueueIsEmpty(q2), 1);

    puts("622. Design Circular Queue: OK");
    return 0;
}