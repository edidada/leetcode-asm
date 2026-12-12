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

static void check_case(int *values, int n, int k, int *expect, int en)
{
    struct ListNode pool[16];
    struct ListNode *head = build(values, n, pool);
    struct ListNode *r = rotateRight(head, k);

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
        int v[] = {1, 2, 3, 4, 5};
        int e[] = {4, 5, 1, 2, 3};
        check_case(v, 5, 2, e, 5);
    }
    {
        int v[] = {1, 2, 3, 4, 5};
        int e[] = {1, 2, 3, 4, 5};
        check_case(v, 5, 0, e, 5);
    }
    {
        int v[] = {1, 2, 3, 4, 5};
        int e[] = {1, 2, 3, 4, 5};
        check_case(v, 5, 5, e, 5);
    }
    {
        int v[] = {0, 1, 2};
        int e[] = {2, 0, 1};
        check_case(v, 3, 4, e, 3);
    }
    {
        check_case(NULL, 0, 3, NULL, 0);
    }
    {
        int v[] = {7};
        int e[] = {7};
        check_case(v, 1, 9, e, 1);
    }

    puts("61. Rotate List: OK");
    return 0;
}
