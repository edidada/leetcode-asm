#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

struct ListNode {
    int val;
    struct ListNode *next;
};

struct ListNode *mergeInBetween(struct ListNode *list1, int a, int b,
                                struct ListNode *list2);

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
    int l1v[] = {0, 1, 2, 3, 4, 5};
    int l2v[] = {1000000, 1000001, 1000002};
    struct ListNode p1[6], p2[3];
    struct ListNode *list1 = build(l1v, 6, p1);
    struct ListNode *list2 = build(l2v, 3, p2);
    struct ListNode *r1 = mergeInBetween(list1, 3, 4, list2);
    int e1[] = {0, 1, 2, 1000000, 1000001, 1000002, 5};
    check_list(r1, e1, 7);

    int m1v[] = {0, 1, 2, 3, 4, 5, 6};
    int m2v[] = {9, 8, 7};
    struct ListNode q1[7], q2[3];
    struct ListNode *m1 = build(m1v, 7, q1);
    struct ListNode *m2 = build(m2v, 3, q2);
    struct ListNode *r2 = mergeInBetween(m1, 2, 5, m2);
    int e2[] = {0, 1, 9, 8, 7, 6};
    check_list(r2, e2, 6);

    int s1v[] = {1, 2, 3};
    int s2v[] = {4};
    struct ListNode s1[3], s2[1];
    struct ListNode *r3 = mergeInBetween(build(s1v, 3, s1), 1, 1,
                                         build(s2v, 1, s2));
    int e3[] = {1, 4, 3};
    check_list(r3, e3, 3);

    puts("1669. Merge In Between Linked Lists: OK");
    return 0;
}
