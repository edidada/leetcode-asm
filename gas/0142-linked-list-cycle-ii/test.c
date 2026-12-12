#include "leetcode.h"
#include "test_util.h"

struct ListNode *detectCycle(struct ListNode *head);

int main(void)
{
    struct ListNode a = {3, NULL};
    struct ListNode b = {2, NULL};
    struct ListNode c = {0, NULL};
    struct ListNode d = {-4, NULL};
    a.next = &b;
    b.next = &c;
    c.next = &d;
    d.next = &b;
    CHECK(detectCycle(&a) == &b);

    struct ListNode x = {1, NULL};
    struct ListNode y = {2, NULL};
    x.next = &y;
    CHECK(detectCycle(&x) == NULL);

    struct ListNode s = {1, NULL};
    s.next = &s;
    CHECK(detectCycle(&s) == &s);

    CHECK(detectCycle(NULL) == NULL);

    puts("142. Linked List Cycle II: OK");
    return 0;
}