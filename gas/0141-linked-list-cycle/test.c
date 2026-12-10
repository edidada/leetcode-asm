#include <stdbool.h>
#include "leetcode.h"
#include "test_util.h"

bool hasCycle(struct ListNode *head);

int main(void)
{
    struct ListNode n1 = {3, NULL};
    struct ListNode n2 = {2, NULL};
    struct ListNode n3 = {0, NULL};
    struct ListNode n4 = {-4, NULL};
    n1.next = &n2;
    n2.next = &n3;
    n3.next = &n4;
    n4.next = &n2;
    CHECK(hasCycle(&n1));

    struct ListNode m1 = {1, NULL};
    struct ListNode m2 = {2, NULL};
    m1.next = &m2;
    CHECK(!hasCycle(&m1));

    CHECK(!hasCycle(NULL));

    struct ListNode s1 = {1, NULL};
    s1.next = &s1;
    CHECK(hasCycle(&s1));

    puts("141. Linked List Cycle: OK");
    return 0;
}
