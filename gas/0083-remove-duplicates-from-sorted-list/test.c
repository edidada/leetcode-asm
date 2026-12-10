#include "leetcode.h"
#include "test_util.h"

struct ListNode *deleteDuplicates(struct ListNode *head);

static struct ListNode *build(int *v, int n, struct ListNode *pool)
{
    for (int i = 0; i < n; ++i) {
        pool[i].val = v[i];
        pool[i].next = (i + 1 < n) ? &pool[i + 1] : NULL;
    }
    return n > 0 ? &pool[0] : NULL;
}

int main(void)
{
    int v1[] = {1, 1, 2};
    struct ListNode p1[3];
    struct ListNode *r = deleteDuplicates(build(v1, 3, p1));
    CHECK_EQ_INT(r->val, 1);
    CHECK_EQ_INT(r->next->val, 2);
    CHECK(r->next->next == NULL);

    int v2[] = {1, 1, 2, 3, 3};
    struct ListNode p2[5];
    r = deleteDuplicates(build(v2, 5, p2));
    CHECK_EQ_INT(r->val, 1);
    CHECK_EQ_INT(r->next->val, 2);
    CHECK_EQ_INT(r->next->next->val, 3);
    CHECK(r->next->next->next == NULL);

    CHECK(deleteDuplicates(NULL) == NULL);

    int v3[] = {1, 1, 1};
    struct ListNode p3[3];
    r = deleteDuplicates(build(v3, 3, p3));
    CHECK_EQ_INT(r->val, 1);
    CHECK(r->next == NULL);

    puts("83. Remove Duplicates from Sorted List: OK");
    return 0;
}
