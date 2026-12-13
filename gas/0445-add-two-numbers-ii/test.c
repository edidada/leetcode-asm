#include "leetcode.h"
#include "test_util.h"

struct ListNode *addTwoNumbers(struct ListNode *l1, struct ListNode *l2);

static void expect_list(struct ListNode *n, const int *v, int len)
{
    for (int i = 0; i < len; i++) {
        CHECK(n != NULL);
        CHECK_EQ_INT(n->val, v[i]);
        n = n->next;
    }
    CHECK(n == NULL);
}

int main(void)
{
    {
        struct ListNode a1 = {7, NULL}, a2 = {2, NULL}, a3 = {4, NULL}, a4 = {3, NULL};
        struct ListNode b1 = {5, NULL}, b2 = {6, NULL}, b3 = {4, NULL};
        a1.next = &a2; a2.next = &a3; a3.next = &a4;
        b1.next = &b2; b2.next = &b3;
        int e[] = {7, 8, 0, 7};
        expect_list(addTwoNumbers(&a1, &b1), e, 4);
    }
    {
        struct ListNode a1 = {2, NULL}, a2 = {4, NULL}, a3 = {3, NULL};
        struct ListNode b1 = {5, NULL}, b2 = {6, NULL}, b3 = {4, NULL};
        a1.next = &a2; a2.next = &a3;
        b1.next = &b2; b2.next = &b3;
        int e[] = {8, 0, 7};
        expect_list(addTwoNumbers(&a1, &b1), e, 3);
    }
    {
        struct ListNode a1 = {0, NULL};
        struct ListNode b1 = {0, NULL};
        int e[] = {0};
        expect_list(addTwoNumbers(&a1, &b1), e, 1);
    }
    {
        struct ListNode a1 = {9, NULL}, a2 = {9, NULL};
        struct ListNode b1 = {1, NULL};
        a1.next = &a2;
        int e[] = {1, 0, 0};
        expect_list(addTwoNumbers(&a1, &b1), e, 3);
    }
    puts("445. Add Two Numbers II: OK");
    return 0;
}