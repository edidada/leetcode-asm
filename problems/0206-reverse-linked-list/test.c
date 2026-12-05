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
    int values[] = {1, 2, 3, 4, 5};
    struct ListNode pool[5];
    struct ListNode *result = reverseList(build(values, 5, pool));

    for (int i = 0; i < 5; ++i) {
        CHECK(result != NULL);
        CHECK_EQ_INT(result->val, 5 - i);
        result = result->next;
    }
    CHECK(result == NULL);

    CHECK(reverseList(NULL) == NULL);

    int one[] = {42};
    struct ListNode one_node;
    result = reverseList(build(one, 1, &one_node));
    CHECK(result == &one_node);
    CHECK_EQ_INT(result->val, 42);
    CHECK(result->next == NULL);

    int two[] = {1, 2};
    struct ListNode two_nodes[2];
    result = reverseList(build(two, 2, two_nodes));
    CHECK_EQ_INT(result->val, 2);
    CHECK_EQ_INT(result->next->val, 1);
    CHECK(result->next->next == NULL);

    puts("206. Reverse Linked List: OK");
    return 0;
}
