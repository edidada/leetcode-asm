#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

struct ListNode {
    int val;
    struct ListNode *next;
};

struct ListNode *deleteDuplicatesUnsorted(struct ListNode *head);

static struct ListNode *build(int *values, int n, struct ListNode *pool)
{
    for (int i = 0; i < n; ++i) {
        pool[i].val = values[i];
        pool[i].next = (i + 1 < n) ? &pool[i + 1] : NULL;
    }
    return n > 0 ? &pool[0] : NULL;
}

static int collect(struct ListNode *head, int *out)
{
    int n = 0;
    while (head != NULL) {
        out[n++] = head->val;
        head = head->next;
    }
    return n;
}

int main(void)
{
    int a1[] = {1, 2, 3, 2};
    struct ListNode p1[4];
    int o1[4];
    int n1 = collect(deleteDuplicatesUnsorted(build(a1, 4, p1)), o1);
    int e1[] = {1, 3};
    CHECK_EQ_INT(n1, 2);
    CHECK_INT_ARRAY(o1, e1, 2);

    int a2[] = {2, 1, 1, 2};
    struct ListNode p2[4];
    int o2[4];
    int n2 = collect(deleteDuplicatesUnsorted(build(a2, 4, p2)), o2);
    CHECK_EQ_INT(n2, 0);

    int a3[] = {1, 1, 2, 2, 3};
    struct ListNode p3[5];
    int o3[5];
    int n3 = collect(deleteDuplicatesUnsorted(build(a3, 5, p3)), o3);
    int e3[] = {3};
    CHECK_EQ_INT(n3, 1);
    CHECK_INT_ARRAY(o3, e3, 1);

    int a4[] = {1};
    struct ListNode p4[1];
    int o4[1];
    int n4 = collect(deleteDuplicatesUnsorted(build(a4, 1, p4)), o4);
    int e4[] = {1};
    CHECK_EQ_INT(n4, 1);
    CHECK_INT_ARRAY(o4, e4, 1);

    int a5[] = {7, 7, 8, 9, 9, 10};
    struct ListNode p5[6];
    int o5[6];
    int n5 = collect(deleteDuplicatesUnsorted(build(a5, 6, p5)), o5);
    int e5[] = {8, 10};
    CHECK_EQ_INT(n5, 2);
    CHECK_INT_ARRAY(o5, e5, 2);

    puts("1836. Remove Duplicates From an Unsorted Linked List: OK");
    return 0;
}
