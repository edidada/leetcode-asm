#include "leetcode.h"
#include "test_util.h"

struct ListNode *removeElements(struct ListNode *head, int val);

static void check_list(struct ListNode *head, const int *expect, int count)
{
    struct ListNode *node = head;
    for (int i = 0; i < count; ++i) {
        CHECK(node != NULL);
        CHECK_EQ_INT(node->val, expect[i]);
        node = node->next;
    }
    CHECK(node == NULL);
}

int main(void)
{
    struct ListNode n1 = {1, NULL};
    struct ListNode n2 = {2, NULL};
    struct ListNode n6a = {6, NULL};
    struct ListNode n3 = {3, NULL};
    struct ListNode n4 = {4, NULL};
    struct ListNode n5 = {5, NULL};
    struct ListNode n6b = {6, NULL};
    n1.next = &n2;
    n2.next = &n6a;
    n6a.next = &n3;
    n3.next = &n4;
    n4.next = &n5;
    n5.next = &n6b;

    int e1[] = {1, 2, 3, 4, 5};
    struct ListNode *r = removeElements(&n1, 6);
    check_list(r, e1, 5);

    struct ListNode m7a = {7, NULL};
    struct ListNode m7b = {7, NULL};
    m7a.next = &m7b;
    CHECK(removeElements(&m7a, 7) == NULL);
    CHECK(removeElements(NULL, 1) == NULL);

    puts("203. Remove Linked List Elements: OK");
    return 0;
}
