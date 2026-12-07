#include "leetcode.h"
#include "test_util.h"

struct ListNode *reverseBetween(struct ListNode *head, int left, int right);

static struct ListNode *build(int *v, int len, struct ListNode *pool)
{
    for (int i = 0; i < len; ++i) {
        pool[i].val = v[i];
        pool[i].next = (i + 1 < len) ? &pool[i + 1] : NULL;
    }
    return &pool[0];
}

static void check(int *v, int len, int l, int r, int *expect)
{
    struct ListNode pool[16];
    struct ListNode *p = reverseBetween(build(v, len, pool), l, r);
    for (int i = 0; i < len; ++i) {
        CHECK(p != NULL);
        CHECK_EQ_INT(p->val, expect[i]);
        p = p->next;
    }
    CHECK(p == NULL);
}

int main(void)
{
    int v1[] = {1, 2, 3, 4, 5};
    int e1[] = {1, 4, 3, 2, 5};
    check(v1, 5, 2, 4, e1);

    int v2[] = {5};
    int e2[] = {5};
    check(v2, 1, 1, 1, e2);

    int v3[] = {3, 5};
    int e3[] = {5, 3};
    check(v3, 2, 1, 2, e3);

    int v4[] = {1, 2, 3};
    int e4[] = {3, 2, 1};
    check(v4, 3, 1, 3, e4);

    puts("92. Reverse Linked List II: OK");
    return 0;
}
