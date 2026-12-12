#include "leetcode.h"
#include "test_util.h"

struct ListNode *insertionSortList(struct ListNode *head);

static int vals(struct ListNode *h, int *out)
{
    int n = 0;
    while (h) {
        out[n++] = h->val;
        h = h->next;
    }
    return n;
}

int main(void)
{
    struct ListNode a = {4, NULL};
    struct ListNode b = {2, NULL};
    struct ListNode c = {1, NULL};
    struct ListNode d = {3, NULL};
    a.next = &b;
    b.next = &c;
    c.next = &d;
    int out[8];
    int n = vals(insertionSortList(&a), out);
    CHECK_EQ_INT(n, 4);
    int e[] = {1, 2, 3, 4};
    CHECK_INT_ARRAY(out, e, 4);

    CHECK(insertionSortList(NULL) == NULL);

    struct ListNode s = {1, NULL};
    CHECK_EQ_INT(vals(insertionSortList(&s), out), 1);
    CHECK_EQ_INT(out[0], 1);

    puts("147. Insertion Sort List: OK");
    return 0;
}