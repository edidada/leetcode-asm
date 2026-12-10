#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

struct ListNode {
    int val;
    struct ListNode *next;
};

int pairSum(struct ListNode *head);

static struct ListNode *build(int *values, int n, struct ListNode *pool)
{
    for (int i = 0; i < n; ++i) {
        pool[i].val = values[i];
        pool[i].next = (i + 1 < n) ? &pool[i + 1] : NULL;
    }
    return n > 0 ? &pool[0] : NULL;
}

int main(void)
{
    int v1[] = {5, 4, 2, 1};
    struct ListNode p1[4];
    CHECK_EQ_INT(pairSum(build(v1, 4, p1)), 6);

    int v2[] = {4, 2, 2, 3};
    struct ListNode p2[4];
    CHECK_EQ_INT(pairSum(build(v2, 4, p2)), 7);

    int v3[] = {1, 100000};
    struct ListNode p3[2];
    CHECK_EQ_INT(pairSum(build(v3, 2, p3)), 100001);

    int v4[] = {1, 2, 3, 4, 5, 6};
    struct ListNode p4[6];
    CHECK_EQ_INT(pairSum(build(v4, 6, p4)), 7);

    int v5[] = {10, 20, 30, 40, 50, 60, 70, 80};
    struct ListNode p5[8];
    CHECK_EQ_INT(pairSum(build(v5, 8, p5)), 90);

    puts("2130. Maximum Twin Sum of a Linked List: OK");
    return 0;
}
