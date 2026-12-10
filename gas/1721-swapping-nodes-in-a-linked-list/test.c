#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

struct ListNode {
    int val;
    struct ListNode *next;
};

struct ListNode *swapNodes(struct ListNode *head, int k);

static struct ListNode *build(int *values, int n, struct ListNode *pool)
{
    for (int i = 0; i < n; ++i) {
        pool[i].val = values[i];
        pool[i].next = (i + 1 < n) ? &pool[i + 1] : NULL;
    }
    return n > 0 ? &pool[0] : NULL;
}

static void check_list(struct ListNode *head, int *expected, int n)
{
    struct ListNode *cur = head;
    for (int i = 0; i < n; ++i) {
        CHECK(cur != NULL);
        CHECK_EQ_INT(cur->val, expected[i]);
        cur = cur->next;
    }
    CHECK(cur == NULL);
}

int main(void)
{
    int v1[] = {1, 2, 3, 4, 5};
    struct ListNode p1[5];
    int e1[] = {1, 4, 3, 2, 5};
    check_list(swapNodes(build(v1, 5, p1), 2), e1, 5);

    int v2[] = {7, 9, 6, 6, 7, 8, 3, 0, 9, 5};
    struct ListNode p2[10];
    int e2[] = {7, 9, 6, 6, 8, 7, 3, 0, 9, 5};
    check_list(swapNodes(build(v2, 10, p2), 5), e2, 10);

    int v3[] = {1, 2};
    struct ListNode p3[2];
    int e3[] = {2, 1};
    check_list(swapNodes(build(v3, 2, p3), 1), e3, 2);

    int v4[] = {1, 2, 3};
    struct ListNode p4[3];
    int e4[] = {3, 2, 1};
    check_list(swapNodes(build(v4, 3, p4), 3), e4, 3);

    puts("1721. Swapping Nodes in a Linked List: OK");
    return 0;
}
