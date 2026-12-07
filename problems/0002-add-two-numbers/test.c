#include "leetcode.h"
#include "test_util.h"

struct ListNode *addTwoNumbers(struct ListNode *l1, struct ListNode *l2);

static struct ListNode *build(int *v, int n, struct ListNode *pool)
{
    for (int i = 0; i < n; ++i) {
        pool[i].val = v[i];
        pool[i].next = (i + 1 < n) ? &pool[i + 1] : NULL;
    }
    return &pool[0];
}

static void check(int *a, int na, int *b, int nb, int *expect, int ne)
{
    struct ListNode p1[16], p2[16];
    struct ListNode *r = addTwoNumbers(build(a, na, p1), build(b, nb, p2));
    for (int i = 0; i < ne; ++i) {
        CHECK(r != NULL);
        CHECK_EQ_INT(r->val, expect[i]);
        r = r->next;
    }
    CHECK(r == NULL);
}

int main(void)
{
    int a1[] = {2, 4, 3};
    int b1[] = {5, 6, 4};
    int e1[] = {7, 0, 8};
    check(a1, 3, b1, 3, e1, 3);

    int a2[] = {0};
    int b2[] = {0};
    int e2[] = {0};
    check(a2, 1, b2, 1, e2, 1);

    int a3[] = {9, 9, 9, 9, 9, 9, 9};
    int b3[] = {9, 9, 9, 9};
    int e3[] = {8, 9, 9, 9, 0, 0, 0, 1};
    check(a3, 7, b3, 4, e3, 8);

    puts("2. Add Two Numbers: OK");
    return 0;
}
