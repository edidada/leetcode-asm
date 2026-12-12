#include "leetcode.h"
#include "test_util.h"

static struct ListNode *build(int *values, int n, struct ListNode *pool)
{
    for (int i = 0; i < n; ++i) {
        pool[i].val = values[i];
        pool[i].next = (i + 1 < n) ? &pool[i + 1] : NULL;
    }
    return n > 0 ? &pool[0] : NULL;
}

static int to_array(struct ListNode *head, int *out)
{
    int n = 0;
    for (struct ListNode *p = head; p; p = p->next) {
        out[n++] = p->val;
    }
    return n;
}

int main(void)
{
    {
        int a[] = {1, 4, 5}, b[] = {1, 3, 4}, c[] = {2, 6};
        struct ListNode pa[3], pb[3], pc[2];
        struct ListNode *lists[] = {build(a, 3, pa), build(b, 3, pb), build(c, 2, pc)};
        int out[8];
        int n = to_array(mergeKLists(lists, 3), out);
        int exp[] = {1, 1, 2, 3, 4, 4, 5, 6};
        CHECK_EQ_INT(n, 8);
        CHECK_INT_ARRAY(out, exp, 8);
    }
    {
        CHECK(mergeKLists(NULL, 0) == NULL);
        struct ListNode *lists[2] = {NULL, NULL};
        CHECK(mergeKLists(lists, 2) == NULL);
    }
    {
        int a[] = {-2, 5};
        struct ListNode pa[2];
        struct ListNode *lists[1] = {build(a, 2, pa)};
        int out[2];
        CHECK_EQ_INT(to_array(mergeKLists(lists, 1), out), 2);
        CHECK_INT_ARRAY(out, a, 2);
    }
    {
        /* 5 条链表，条数奇数，验证分治归并的「末位上移」分支 */
        int v[5][2] = {{1, 9}, {2, 8}, {3, 7}, {4, 6}, {5, 5}};
        struct ListNode pool[5][2];
        struct ListNode *lists[5];
        for (int i = 0; i < 5; i++) {
            lists[i] = build(v[i], 2, pool[i]);
        }
        int out[10];
        int exp[] = {1, 2, 3, 4, 5, 5, 6, 7, 8, 9};
        CHECK_EQ_INT(to_array(mergeKLists(lists, 5), out), 10);
        CHECK_INT_ARRAY(out, exp, 10);
    }

    puts("23. Merge k Sorted Lists: OK");
    return 0;
}
