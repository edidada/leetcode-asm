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

static void check_case(int *values, int n, int k, int *exp)
{
    struct ListNode pool[16];
    struct ListNode *head = build(values, n, pool);
    int out[16];
    CHECK_EQ_INT(to_array(reverseKGroup(head, k), out), n);
    for (int i = 0; i < n; i++) {
        CHECK_EQ_INT(out[i], exp[i]);
    }
}

int main(void)
{
    {
        int v[] = {1, 2, 3, 4, 5};
        int e[] = {2, 1, 4, 3, 5};
        check_case(v, 5, 2, e);
    }
    {
        int v[] = {1, 2, 3, 4, 5};
        int e[] = {3, 2, 1, 4, 5};
        check_case(v, 5, 3, e);
    }
    {
        int v[] = {1, 2, 3, 4, 5, 6};
        int e[] = {3, 2, 1, 6, 5, 4};
        check_case(v, 6, 3, e);
    }
    {
        int v[] = {1};
        int e[] = {1};
        check_case(v, 1, 1, e);
    }
    {
        int v[] = {1, 2};
        int e[] = {1, 2};
        check_case(v, 2, 3, e);
    }
    CHECK(reverseKGroup(NULL, 2) == NULL);

    puts("25. Reverse Nodes in k-Group: OK");
    return 0;
}
