#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

struct ListNode {
    int val;
    struct ListNode *next;
};

struct ListNode *mergeNodes(struct ListNode *head);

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
    int v1[] = {0, 1, 2, 3, 0};
    struct ListNode p1[5];
    int e1[] = {6};
    check_list(mergeNodes(build(v1, 5, p1)), e1, 1);

    int v2[] = {0, 1, 2, 3, 0, 4, 5, 0};
    struct ListNode p2[8];
    int e2[] = {6, 9};
    check_list(mergeNodes(build(v2, 8, p2)), e2, 2);

    int v3[] = {0, 1, 0};
    struct ListNode p3[3];
    int e3[] = {1};
    check_list(mergeNodes(build(v3, 3, p3)), e3, 1);

    int v4[] = {0, 0};
    struct ListNode p4[2];
    check_list(mergeNodes(build(v4, 2, p4)), NULL, 0);

    int v5[] = {0, 2, 2, 0, 3, 0};
    struct ListNode p5[6];
    int e5[] = {4, 3};
    check_list(mergeNodes(build(v5, 6, p5)), e5, 2);

    int v6[] = {0, 1, 1, 0, 1, 0, 1, 0};
    struct ListNode p6[8];
    int e6[] = {2, 1, 1};
    check_list(mergeNodes(build(v6, 8, p6)), e6, 3);

    puts("2181. Merge Nodes in Between Zeros: OK");
    return 0;
}
