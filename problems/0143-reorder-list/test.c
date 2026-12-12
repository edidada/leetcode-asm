#include "leetcode.h"
#include "test_util.h"

void reorderList(struct ListNode *head);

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
    struct ListNode a = {1, NULL};
    struct ListNode b = {2, NULL};
    struct ListNode c = {3, NULL};
    struct ListNode d = {4, NULL};
    a.next = &b;
    b.next = &c;
    c.next = &d;
    reorderList(&a);
    int out[8];
    CHECK_EQ_INT(vals(&a, out), 4);
    int e1[] = {1, 4, 2, 3};
    CHECK_INT_ARRAY(out, e1, 4);

    struct ListNode p = {1, NULL};
    struct ListNode q = {2, NULL};
    struct ListNode r = {3, NULL};
    struct ListNode s = {4, NULL};
    struct ListNode t = {5, NULL};
    p.next = &q;
    q.next = &r;
    r.next = &s;
    s.next = &t;
    reorderList(&p);
    CHECK_EQ_INT(vals(&p, out), 5);
    int e2[] = {1, 5, 2, 4, 3};
    CHECK_INT_ARRAY(out, e2, 5);

    struct ListNode one = {9, NULL};
    reorderList(&one);
    CHECK_EQ_INT(one.next == NULL, 1);

    puts("143. Reorder List: OK");
    return 0;
}