#include "leetcode.h"
#include "test_util.h"

struct ListNode *removeNthFromEnd(struct ListNode *head, int n);

static struct ListNode *build(int *v, int len, struct ListNode *pool)
{
    for (int i = 0; i < len; ++i) {
        pool[i].val = v[i];
        pool[i].next = (i + 1 < len) ? &pool[i + 1] : NULL;
    }
    return &pool[0];
}

int main(void)
{
    int v1[] = {1, 2, 3, 4, 5};
    struct ListNode p1[5];
    struct ListNode *r = removeNthFromEnd(build(v1, 5, p1), 2);
    CHECK_EQ_INT(r->val, 1);
    CHECK_EQ_INT(r->next->val, 2);
    CHECK_EQ_INT(r->next->next->val, 3);
    CHECK_EQ_INT(r->next->next->next->val, 5);
    CHECK(r->next->next->next->next == NULL);

    int v2[] = {1};
    struct ListNode p2[1];
    CHECK(removeNthFromEnd(build(v2, 1, p2), 1) == NULL);

    int v3[] = {1, 2};
    struct ListNode p3[2];
    r = removeNthFromEnd(build(v3, 2, p3), 1);
    CHECK_EQ_INT(r->val, 1);
    CHECK(r->next == NULL);

    puts("19. Remove Nth Node From End of List: OK");
    return 0;
}
