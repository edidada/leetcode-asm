#include "leetcode.h"
#include "test_util.h"

struct ListNode *oddEvenList(struct ListNode *head);

static struct ListNode *build(int *v, int n, struct ListNode *pool)
{
    for (int i = 0; i < n; i++) {
        pool[i].val = v[i];
        pool[i].next = (i + 1 < n) ? &pool[i + 1] : NULL;
    }
    return n ? &pool[0] : NULL;
}

static void check(struct ListNode *h, int *want, int n)
{
    for (int i = 0; i < n; i++) {
        CHECK(h != NULL);
        CHECK_EQ_INT(h->val, want[i]);
        h = h->next;
    }
    CHECK(h == NULL);
}

int main(void)
{
    {
        int v[] = {1, 2, 3, 4, 5};
        struct ListNode pool[5];
        struct ListNode *h = oddEvenList(build(v, 5, pool));
        int w[] = {1, 3, 5, 2, 4};
        check(h, w, 5);
    }
    {
        int v[] = {2, 1, 3, 5, 6, 4, 7};
        struct ListNode pool[7];
        struct ListNode *h = oddEvenList(build(v, 7, pool));
        int w[] = {2, 3, 6, 7, 1, 5, 4};
        check(h, w, 7);
    }
    {
        int v[] = {1};
        struct ListNode pool[1];
        struct ListNode *h = oddEvenList(build(v, 1, pool));
        int w[] = {1};
        check(h, w, 1);
    }

    puts("328. Odd Even Linked List: OK");
    return 0;
}