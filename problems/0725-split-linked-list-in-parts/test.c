#include "leetcode.h"
#include "test_util.h"

struct ListNode **splitListToParts(struct ListNode *head, int k, int *returnSize);

int main(void)
{
    struct ListNode n[10];
    int i;
    for (i = 0; i < 10; i++) {
        n[i].val = i + 1;
        n[i].next = (i == 9) ? NULL : &n[i + 1];
    }

    int sz = 0;
    struct ListNode **parts = splitListToParts(&n[0], 3, &sz);
    CHECK_EQ_INT(sz, 3);
    CHECK_EQ_INT(parts[0]->val, 1);
    CHECK_EQ_INT(parts[0]->next->next->next->val, 4);
    CHECK(parts[0]->next->next->next->next == NULL);
    CHECK_EQ_INT(parts[1]->val, 5);
    CHECK_EQ_INT(parts[1]->next->next->val, 7);
    CHECK(parts[1]->next->next->next == NULL);
    CHECK_EQ_INT(parts[2]->val, 8);
    CHECK_EQ_INT(parts[2]->next->next->val, 10);
    CHECK(parts[2]->next->next->next == NULL);

    struct ListNode single = {42, NULL};
    int sz2 = 0;
    struct ListNode **p2 = splitListToParts(&single, 5, &sz2);
    CHECK_EQ_INT(sz2, 5);
    CHECK_EQ_INT(p2[0]->val, 42);
    CHECK(p2[1] == NULL);
    CHECK(p2[4] == NULL);

    puts("725. Split Linked List in Parts: OK");
    return 0;
}
