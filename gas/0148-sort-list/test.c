#include "leetcode.h"
#include "test_util.h"

static struct ListNode nodes[64];

static struct ListNode *build(const int *v, int n)
{
    for (int i = 0; i < n; i++) {
        nodes[i].val = v[i];
        nodes[i].next = (i + 1 < n) ? &nodes[i + 1] : NULL;
    }
    return n ? &nodes[0] : NULL;
}

static void check_list(struct ListNode *h, const int *exp, int n)
{
    for (int i = 0; i < n; i++) {
        CHECK(h != NULL);
        CHECK_EQ_INT(h->val, exp[i]);
        h = h->next;
    }
    CHECK(h == NULL);
}

int main(void)
{
    int a[] = {4, 2, 1, 3};
    int ea[] = {1, 2, 3, 4};
    check_list(sortList(build(a, 4)), ea, 4);

    CHECK(sortList(NULL) == NULL);

    int b[] = {1};
    int eb[] = {1};
    check_list(sortList(build(b, 1)), eb, 1);

    int c[] = {-1, 5, 3, 4, 0};
    int ec[] = {-1, 0, 3, 4, 5};
    check_list(sortList(build(c, 5)), ec, 5);

    int d[] = {5, 5, 5, 1};
    int ed[] = {1, 5, 5, 5};
    check_list(sortList(build(d, 4)), ed, 4);

    int e[] = {3, 2};
    int ee[] = {2, 3};
    check_list(sortList(build(e, 2)), ee, 2);

    puts("148. Sort List: OK");
    return 0;
}