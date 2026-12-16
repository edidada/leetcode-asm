#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    MyLinkedList *l = myLinkedListCreate();
    myLinkedListAddAtHead(l, 1);
    myLinkedListAddAtTail(l, 3);
    myLinkedListAddAtIndex(l, 1, 2);       /* 1 2 3 */
    CHECK_EQ_INT(myLinkedListGet(l, 0), 1);
    CHECK_EQ_INT(myLinkedListGet(l, 1), 2);
    CHECK_EQ_INT(myLinkedListGet(l, 2), 3);
    CHECK_EQ_INT(myLinkedListGet(l, 3), -1);
    CHECK_EQ_INT(myLinkedListGet(l, -1), -1);
    myLinkedListDeleteAtIndex(l, 1);       /* 1 3 */
    CHECK_EQ_INT(myLinkedListGet(l, 1), 3);
    CHECK_EQ_INT(myLinkedListGet(l, 2), -1);

    /* index 超界不插入 */
    myLinkedListAddAtIndex(l, 5, 9);
    CHECK_EQ_INT(myLinkedListGet(l, 2), -1);

    /* 删除头结点 */
    myLinkedListDeleteAtIndex(l, 0);       /* 3 */
    CHECK_EQ_INT(myLinkedListGet(l, 0), 3);
    myLinkedListAddAtHead(l, 7);           /* 7 3 */
    CHECK_EQ_INT(myLinkedListGet(l, 0), 7);
    CHECK_EQ_INT(myLinkedListGet(l, 1), 3);

    /* 尾部追加使数组扩容 */
    for (int i = 0; i < 40; i++)
        myLinkedListAddAtTail(l, 100 + i);
    CHECK_EQ_INT(myLinkedListGet(l, 1), 3);
    CHECK_EQ_INT(myLinkedListGet(l, 2), 100);
    CHECK_EQ_INT(myLinkedListGet(l, 41), 139);
    CHECK_EQ_INT(myLinkedListGet(l, 42), -1);

    /* 从中间删除并检查后续元素 */
    myLinkedListDeleteAtIndex(l, 2);
    CHECK_EQ_INT(myLinkedListGet(l, 2), 101);
    CHECK_EQ_INT(myLinkedListGet(l, 40), 139);
    CHECK_EQ_INT(myLinkedListGet(l, 41), -1);

    /* 删除全部后再添加 */
    MyLinkedList *e = myLinkedListCreate();
    myLinkedListAddAtIndex(e, 0, 5);
    CHECK_EQ_INT(myLinkedListGet(e, 0), 5);
    myLinkedListDeleteAtIndex(e, 0);
    CHECK_EQ_INT(myLinkedListGet(e, 0), -1);
    CHECK_EQ_INT(myLinkedListGet(e, -3), -1);
    myLinkedListDeleteAtIndex(e, 5);

    puts("707. Design Linked List: OK");
    return 0;
}