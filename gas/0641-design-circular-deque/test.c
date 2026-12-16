#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    MyCircularDeque *d = myCircularDequeCreate(3);
    CHECK_EQ_INT(myCircularDequeInsertLast(d, 1), 1);
    CHECK_EQ_INT(myCircularDequeInsertLast(d, 2), 1);
    CHECK_EQ_INT(myCircularDequeInsertFront(d, 3), 1);
    CHECK_EQ_INT(myCircularDequeInsertFront(d, 4), 0);
    CHECK_EQ_INT(myCircularDequeGetRear(d), 2);
    CHECK_EQ_INT(myCircularDequeIsFull(d), 1);
    CHECK_EQ_INT(myCircularDequeDeleteLast(d), 1);
    CHECK_EQ_INT(myCircularDequeInsertFront(d, 4), 1);
    CHECK_EQ_INT(myCircularDequeGetFront(d), 4);
    CHECK_EQ_INT(myCircularDequeGetRear(d), 1);
    CHECK_EQ_INT(myCircularDequeDeleteFront(d), 1);
    CHECK_EQ_INT(myCircularDequeGetFront(d), 3);

    /* 反复回绕，k = 2 */
    MyCircularDeque *d2 = myCircularDequeCreate(2);
    CHECK_EQ_INT(myCircularDequeInsertFront(d2, 1), 1);  /* [1] */
    CHECK_EQ_INT(myCircularDequeInsertFront(d2, 2), 1);  /* [2,1] */
    CHECK_EQ_INT(myCircularDequeInsertLast(d2, 3), 0);   /* full */
    CHECK_EQ_INT(myCircularDequeDeleteLast(d2), 1);      /* [2] */
    CHECK_EQ_INT(myCircularDequeInsertLast(d2, 4), 1);   /* [2,4] */
    CHECK_EQ_INT(myCircularDequeGetFront(d2), 2);
    CHECK_EQ_INT(myCircularDequeGetRear(d2), 4);
    CHECK_EQ_INT(myCircularDequeDeleteFront(d2), 1);     /* [4] */
    CHECK_EQ_INT(myCircularDequeDeleteFront(d2), 1);     /* [] */
    CHECK_EQ_INT(myCircularDequeIsEmpty(d2), 1);
    CHECK_EQ_INT(myCircularDequeDeleteFront(d2), 0);
    CHECK_EQ_INT(myCircularDequeDeleteLast(d2), 0);
    CHECK_EQ_INT(myCircularDequeGetFront(d2), -1);
    CHECK_EQ_INT(myCircularDequeGetRear(d2), -1);
    CHECK_EQ_INT(myCircularDequeInsertFront(d2, 5), 1);
    CHECK_EQ_INT(myCircularDequeGetFront(d2), 5);
    CHECK_EQ_INT(myCircularDequeGetRear(d2), 5);

    puts("641. Design Circular Deque: OK");
    return 0;
}