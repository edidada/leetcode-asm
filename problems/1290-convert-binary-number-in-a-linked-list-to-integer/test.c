#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

struct ListNode {
    int val;
    struct ListNode *next;
};

int getDecimalValue(struct ListNode *head);

static struct ListNode *build(int *values, int n, struct ListNode *pool)
{
    for (int i = 0; i < n; ++i) {
        pool[i].val = values[i];
        pool[i].next = (i + 1 < n) ? &pool[i + 1] : NULL;
    }
    return n > 0 ? &pool[0] : NULL;
}

static void check_case(int *values, int n, int expected)
{
    struct ListNode pool[32];
    CHECK_EQ_INT(getDecimalValue(build(values, n, pool)), expected);
}

int main(void)
{
    int a1[] = {1, 0, 1};
    check_case(a1, 3, 5);

    int a2[] = {0};
    check_case(a2, 1, 0);

    int a3[] = {1};
    check_case(a3, 1, 1);

    int a4[] = {1, 0, 0, 1, 0, 0, 1, 1, 1, 0, 0, 0, 0, 0, 0};
    check_case(a4, 15, 18880);

    int a5[] = {1, 1, 1, 1};
    check_case(a5, 4, 15);

    int a6[] = {0, 0, 0};
    check_case(a6, 3, 0);

    int a7[] = {1, 0, 1, 0};
    check_case(a7, 4, 10);

    puts("1290. Convert Binary Number in a Linked List to Integer: OK");
    return 0;
}
