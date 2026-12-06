#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

struct ListNode {
    int val;
    struct ListNode *next;
};

int *nodesBetweenCriticalPoints(struct ListNode *head, int *returnSize);

static struct ListNode *build(int *values, int n, struct ListNode *pool)
{
    for (int i = 0; i < n; ++i) {
        pool[i].val = values[i];
        pool[i].next = (i + 1 < n) ? &pool[i + 1] : NULL;
    }
    return n > 0 ? &pool[0] : NULL;
}

static void check_case(int *values, int n, int exp_min, int exp_max)
{
    struct ListNode pool[32];
    int size = 0;
    int *r = nodesBetweenCriticalPoints(build(values, n, pool), &size);
    int expected[] = {exp_min, exp_max};
    CHECK_EQ_INT(size, 2);
    CHECK_INT_ARRAY(r, expected, 2);
}

int main(void)
{
    int a1[] = {1, 2, 3, 4};
    check_case(a1, 4, -1, -1);

    int a2[] = {5, 3, 1, 2, 5, 1, 2};
    check_case(a2, 7, 1, 3);

    int a3[] = {1, 3, 2, 2, 3, 2, 1};
    check_case(a3, 7, 3, 3);

    int a4[] = {2, 3, 3, 2};
    check_case(a4, 4, -1, -1);

    int a5[] = {6, 4, 1, 2, 3};
    check_case(a5, 5, -1, -1);

    int a6[] = {1};
    check_case(a6, 1, -1, -1);

    puts("2058. Find the Minimum and Maximum Number of Nodes Between Critical Points: OK");
    return 0;
}
