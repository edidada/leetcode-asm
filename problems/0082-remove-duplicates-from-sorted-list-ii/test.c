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

static void check_case(int *values, int n, int *expect, int en)
{
    struct ListNode pool[16];
    struct ListNode *head = build(values, n, pool);
    struct ListNode *r = deleteDuplicates(head);

    for (int i = 0; i < en; ++i) {
        CHECK(r != NULL);
        if (r == NULL) {
            return;
        }
        CHECK_EQ_INT(r->val, expect[i]);
        r = r->next;
    }
    CHECK(r == NULL);
}

int main(void)
{
    {
        int v[] = {1, 2, 3, 3, 4, 4, 5};
        int e[] = {1, 2, 5};
        check_case(v, 7, e, 3);
    }
    {
        int v[] = {1, 1, 1, 2, 3};
        int e[] = {2, 3};
        check_case(v, 5, e, 2);
    }
    {
        int v[] = {1, 1};
        check_case(v, 2, NULL, 0);
    }
    {
        int v[] = {1, 2};
        int e[] = {1, 2};
        check_case(v, 2, e, 2);
    }
    {
        int v[] = {2, 2, 2};
        check_case(v, 3, NULL, 0);
    }

    puts("82. Remove Duplicates from Sorted List II: OK");
    return 0;
}
