#include "leetcode.h"
#include "test_util.h"

int numComponents(struct ListNode *head, int *nums, int numsSize);

static struct ListNode *build(struct ListNode *n, int count, const int *vals)
{
    int i;
    for (i = 0; i < count; i++) {
        n[i].val = vals[i];
        n[i].next = (i + 1 < count) ? &n[i + 1] : NULL;
    }
    return &n[0];
}

int main(void)
{
    struct ListNode n1[4];
    int v1[] = {0, 1, 2, 3};
    struct ListNode *h1 = build(n1, 4, v1);
    int a[] = {0, 1, 3};
    CHECK_EQ_INT(numComponents(h1, a, 3), 2);

    struct ListNode n2[5];
    int v2[] = {0, 1, 2, 3, 4};
    struct ListNode *h2 = build(n2, 5, v2);
    int b[] = {0, 3, 1, 4};
    CHECK_EQ_INT(numComponents(h2, b, 4), 2);

    struct ListNode n3[2];
    int v3[] = {1, 2};
    struct ListNode *h3 = build(n3, 2, v3);
    int c[] = {5};
    CHECK_EQ_INT(numComponents(h3, c, 1), 0);

    puts("817. Linked List Components: OK");
    return 0;
}
