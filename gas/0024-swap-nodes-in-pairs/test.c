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

static void check_case(int *values, int n, int *exp)
{
    struct ListNode pool[16];
    struct ListNode *head = build(values, n, pool);
    int out[16];
    CHECK_EQ_INT(to_array(swapPairs(head), out), n);
    for (int i = 0; i < n; i++) {
        CHECK_EQ_INT(out[i], exp[i]);
    }
}

int main(void)
{
    {
        int v[] = {1, 2, 3, 4};
        int e[] = {2, 1, 4, 3};
        check_case(v, 4, e);
    }
    {
        int v[] = {1, 2, 3};
        int e[] = {2, 1, 3};
        check_case(v, 3, e);
    }
    {
        int v[] = {7};
        int e[] = {7};
        check_case(v, 1, e);
    }
    {
        int v[] = {-1, 0, 5, 9, 11, 4};
        int e[] = {0, -1, 9, 5, 4, 11};
        check_case(v, 6, e);
    }
    CHECK(swapPairs(NULL) == NULL);

    puts("24. Swap Nodes in Pairs: OK");
    return 0;
}
