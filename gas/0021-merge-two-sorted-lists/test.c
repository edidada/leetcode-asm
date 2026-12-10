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

static void check_merge(int *a, int na, int *b, int nb, int *expected, int total)
{
    struct ListNode pool_a[16];
    struct ListNode pool_b[16];
    struct ListNode *merged =
        mergeTwoLists(build(a, na, pool_a), build(b, nb, pool_b));

    int i = 0;
    while (merged != NULL) {
        CHECK(i < total);
        CHECK_EQ_INT(merged->val, expected[i]);
        ++i;
        merged = merged->next;
    }
    CHECK_EQ_INT(i, total);
}

int main(void)
{
    int a1[] = {1, 2, 4};
    int b1[] = {1, 3, 4};
    int e1[] = {1, 1, 2, 3, 4, 4};
    check_merge(a1, 3, b1, 3, e1, 6);

    int e2[] = {0};
    check_merge(NULL, 0, NULL, 0, e2, 0);

    int e3[] = {5};
    int b3[] = {5};
    check_merge(NULL, 0, b3, 1, e3, 1);
    check_merge(b3, 1, NULL, 0, e3, 1);

    int a4[] = {-10, -5, 0, 3};
    int b4[] = {-8, -2, 7, 9, 11};
    int e4[] = {-10, -8, -5, -2, 0, 3, 7, 9, 11};
    check_merge(a4, 4, b4, 5, e4, 9);

    int a5[] = {1, 1, 1};
    int b5[] = {1, 1};
    int e5[] = {1, 1, 1, 1, 1};
    check_merge(a5, 3, b5, 2, e5, 5);

    puts("21. Merge Two Sorted Lists: OK");
    return 0;
}
