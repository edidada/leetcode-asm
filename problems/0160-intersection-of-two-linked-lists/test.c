#include "leetcode.h"
#include "test_util.h"

struct ListNode *getIntersectionNode(struct ListNode *headA, struct ListNode *headB);

int main(void)
{
    struct ListNode c1 = {8, NULL};
    struct ListNode c2 = {4, NULL};
    struct ListNode c3 = {5, NULL};
    c1.next = &c2;
    c2.next = &c3;

    struct ListNode a1 = {4, NULL};
    struct ListNode a2 = {1, NULL};
    a1.next = &a2;
    a2.next = &c1;

    struct ListNode b1 = {5, NULL};
    struct ListNode b2 = {6, NULL};
    struct ListNode b3 = {1, NULL};
    b1.next = &b2;
    b2.next = &b3;
    b3.next = &c1;

    CHECK(getIntersectionNode(&a1, &b1) == &c1);

    struct ListNode x1 = {2, NULL};
    struct ListNode x2 = {4, NULL};
    struct ListNode y1 = {1, NULL};
    struct ListNode y2 = {9, NULL};
    x1.next = &x2;
    y1.next = &y2;
    CHECK(getIntersectionNode(&x1, &y1) == NULL);

    struct ListNode z1 = {1, NULL};
    CHECK(getIntersectionNode(&z1, &z1) == &z1);

    puts("160. Intersection of Two Linked Lists: OK");
    return 0;
}
