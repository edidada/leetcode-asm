#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

struct ListNode {
    int val;
    struct ListNode *next;
};

struct ListNode *doubleIt(struct ListNode *head);

static struct ListNode *build(int *v, int n, struct ListNode *pool)
{
    for (int i = 0; i < n; ++i) {
        pool[i].val = v[i];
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
    int v1[] = {1, 8, 9};
    int e1[] = {3, 7, 8};
    struct ListNode p1[3];
    check_list(doubleIt(build(v1, 3, p1)), e1, 3);

    int v2[] = {9, 9, 9};
    int e2[] = {1, 9, 9, 8};
    struct ListNode p2[3];
    check_list(doubleIt(build(v2, 3, p2)), e2, 4);

    int v3[] = {5};
    int e3[] = {1, 0};
    struct ListNode p3[1];
    check_list(doubleIt(build(v3, 1, p3)), e3, 2);

    int v4[] = {0};
    int e4[] = {0};
    struct ListNode p4[1];
    check_list(doubleIt(build(v4, 1, p4)), e4, 1);

    puts("2816. Double a Number Represented as a Linked List: OK");
    return 0;
}
