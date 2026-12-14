#include <stdio.h>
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

int main(void)
{
    int v1[] = {2, 1, 5};
    struct ListNode p1[3];
    int rs = 0;
    int *r1 = nextLargerNodes(build(v1, 3, p1), &rs);
    CHECK_EQ_INT(rs, 3);
    int e1[] = {5, 5, 0};
    for (int i = 0; i < 3; i++)
        CHECK_EQ_INT(r1[i], e1[i]);

    int v2[] = {2, 7, 4, 3, 5};
    struct ListNode p2[5];
    int *r2 = nextLargerNodes(build(v2, 5, p2), &rs);
    CHECK_EQ_INT(rs, 5);
    int e2[] = {7, 0, 5, 5, 0};
    for (int i = 0; i < 5; i++)
        CHECK_EQ_INT(r2[i], e2[i]);

    int v3[] = {1, 7, 5, 1, 9, 2, 8};
    struct ListNode p3[7];
    int *r3 = nextLargerNodes(build(v3, 7, p3), &rs);
    CHECK_EQ_INT(rs, 7);
    int e3[] = {7, 9, 9, 9, 0, 8, 0};
    for (int i = 0; i < 7; i++)
        CHECK_EQ_INT(r3[i], e3[i]);

    int v4[] = {5, 5, 5};
    struct ListNode p4[3];
    int *r4 = nextLargerNodes(build(v4, 3, p4), &rs);
    int e4[] = {0, 0, 0};
    for (int i = 0; i < 3; i++)
        CHECK_EQ_INT(r4[i], e4[i]);

    puts("1019. Next Greater Node In Linked List: OK");
    return 0;
}
