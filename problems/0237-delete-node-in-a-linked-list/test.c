#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    struct ListNode n1 = {4, NULL};
    struct ListNode n2 = {5, NULL};
    struct ListNode n3 = {1, NULL};
    struct ListNode n4 = {9, NULL};
    n1.next = &n2;
    n2.next = &n3;
    n3.next = &n4;

    deleteNode(&n2);
    CHECK(n1.next == &n2);
    CHECK_EQ_INT(n2.val, 1);
    CHECK(n2.next == &n4);
    CHECK_EQ_INT(n3.val, 1);
    CHECK(n3.next == &n4);
    CHECK(n4.next == NULL);

    struct ListNode a = {1, NULL};
    struct ListNode b = {2, NULL};
    a.next = &b;
    deleteNode(&a);
    CHECK_EQ_INT(a.val, 2);
    CHECK(a.next == NULL);

    puts("237. Delete Node in a Linked List: OK");
    return 0;
}
