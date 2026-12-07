#include "leetcode.h"
#include "test_util.h"

struct ListNode *partition(struct ListNode *head, int x);

static struct ListNode *build(int *v, int n, struct ListNode *pool)
{
    for (int i = 0; i < n; ++i) {
        pool[i].val = v[i];
        pool[i].next = (i + 1 < n) ? &pool[i + 1] : NULL;
    }
    return n > 0 ? &pool[0] : NULL;
}

static void check(int *v, int n, int x, int *expect)
{
    struct ListNode pool[16];
    struct ListNode *r = partition(build(v, n, pool), x);
    for (int i = 0; i < n; ++i) {
        CHECK(r != NULL);
        CHECK_EQ_INT(r->val, expect[i]);
        r = r->next;
    }
    CHECK(r == NULL);
}

int main(void)
{
    int v1[] = {1, 4, 3, 2, 5, 2};
    int e1[] = {1, 2, 2, 4, 3, 5};
    check(v1, 6, 3, e1);

    int v2[] = {2, 1};
    int e2[] = {1, 2};
    check(v2, 2, 2, e2);

    int v3[] = {1};
    int e3[] = {1};
    check(v3, 1, 0, e3);

    puts("86. Partition List: OK");
    return 0;
}
