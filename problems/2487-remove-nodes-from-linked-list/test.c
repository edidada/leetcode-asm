#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

struct ListNode {
    int val;
    struct ListNode *next;
};

struct ListNode *removeNodes(struct ListNode *head);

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
    for (int i = 0; i < n; ++i) {
        CHECK(head != NULL);
        CHECK_EQ_INT(head->val, expected[i]);
        head = head->next;
    }
    CHECK(head == NULL);
}

int main(void)
{
    int v1[] = {5, 2, 13, 3, 8};
    int e1[] = {13, 8};
    struct ListNode p1[5];
    check_list(removeNodes(build(v1, 5, p1)), e1, 2);

    int v2[] = {1, 1, 1, 1};
    int e2[] = {1, 1, 1, 1};
    struct ListNode p2[4];
    check_list(removeNodes(build(v2, 4, p2)), e2, 4);

    int v3[] = {1, 2, 3};
    int e3[] = {3};
    struct ListNode p3[3];
    check_list(removeNodes(build(v3, 3, p3)), e3, 1);

    int v4[] = {3, 2, 1};
    int e4[] = {3, 2, 1};
    struct ListNode p4[3];
    check_list(removeNodes(build(v4, 3, p4)), e4, 3);

    int v5[] = {5};
    int e5[] = {5};
    struct ListNode p5[1];
    check_list(removeNodes(build(v5, 1, p5)), e5, 1);

    int v6[] = {1, 2};
    int e6[] = {2};
    struct ListNode p6[2];
    check_list(removeNodes(build(v6, 2, p6)), e6, 1);

    puts("2487. Remove Nodes From Linked List: OK");
    return 0;
}
