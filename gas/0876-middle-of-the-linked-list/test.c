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
    int a[] = {1, 2, 3, 4, 5};
    struct ListNode pool_a[5];
    struct ListNode *middle = middleNode(build(a, 5, pool_a));
    CHECK(middle == &pool_a[2]);
    CHECK_EQ_INT(middle->val, 3);

    int b[] = {1, 2, 3, 4, 5, 6};
    struct ListNode pool_b[6];
    middle = middleNode(build(b, 6, pool_b));
    CHECK(middle == &pool_b[3]);
    CHECK_EQ_INT(middle->val, 4);

    int c[] = {42};
    struct ListNode pool_c[1];
    middle = middleNode(build(c, 1, pool_c));
    CHECK(middle == &pool_c[0]);

    CHECK(middleNode(NULL) == NULL);

    puts("876. Middle of the Linked List: OK");
    return 0;
}
