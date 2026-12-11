#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

struct ListNode {
    int val;
    struct ListNode *next;
};

struct ListNode *insertGreatestCommonDivisors(struct ListNode *head);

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
    int v1[] = {18, 6, 10, 3};
    int e1[] = {18, 6, 6, 2, 10, 1, 3};
    struct ListNode p1[4];
    check_list(insertGreatestCommonDivisors(build(v1, 4, p1)), e1, 7);

    int v2[] = {7};
    int e2[] = {7};
    struct ListNode p2[1];
    check_list(insertGreatestCommonDivisors(build(v2, 1, p2)), e2, 1);

    int v3[] = {1, 2};
    int e3[] = {1, 1, 2};
    struct ListNode p3[2];
    check_list(insertGreatestCommonDivisors(build(v3, 2, p3)), e3, 3);

    CHECK(insertGreatestCommonDivisors(NULL) == NULL);

    puts("2807. Insert Greatest Common Divisors in Linked List: OK");
    return 0;
}
