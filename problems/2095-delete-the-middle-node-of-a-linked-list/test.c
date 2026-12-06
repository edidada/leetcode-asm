#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

struct ListNode {
    int val;
    struct ListNode *next;
};

struct ListNode *deleteMiddle(struct ListNode *head);

static struct ListNode *build(int *values, int n, struct ListNode *pool)
{
    for (int i = 0; i < n; ++i) {
        pool[i].val = values[i];
        pool[i].next = (i + 1 < n) ? &pool[i + 1] : NULL;
    }
    return n > 0 ? &pool[0] : NULL;
}

static void check(struct ListNode *head, int *expected, int n)
{
    struct ListNode *node = head;
    for (int i = 0; i < n; ++i) {
        CHECK(node != NULL);
        CHECK_EQ_INT(node->val, expected[i]);
        node = node->next;
    }
    CHECK(node == NULL);
}

int main(void)
{
    int a1[] = {1, 2, 3, 4, 5};
    struct ListNode p1[5];
    int e1[] = {1, 2, 4, 5};
    check(deleteMiddle(build(a1, 5, p1)), e1, 4);

    int a2[] = {1, 2, 3, 4};
    struct ListNode p2[4];
    int e2[] = {1, 2, 4};
    check(deleteMiddle(build(a2, 4, p2)), e2, 3);

    int a3[] = {1, 2};
    struct ListNode p3[2];
    int e3[] = {1};
    check(deleteMiddle(build(a3, 2, p3)), e3, 1);

    int a4[] = {7};
    struct ListNode p4[1];
    check(deleteMiddle(build(a4, 1, p4)), NULL, 0);

    CHECK(deleteMiddle(NULL) == NULL);

    puts("2095. Delete the Middle Node of a Linked List: OK");
    return 0;
}
