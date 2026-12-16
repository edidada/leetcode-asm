#include <stdio.h>
#include <stdlib.h>
#include "leetcode.h"
#include "test_util.h"

static struct ListNode *build(const int *v, int n)
{
    struct ListNode *head = NULL;
    for (int i = n - 1; i >= 0; i--) {
        struct ListNode *nd = malloc(sizeof(*nd));
        nd->val = v[i];
        nd->next = head;
        head = nd;
    }
    return head;
}

int main(void)
{
    int v[] = {1, 2, 3};
    ListRandom *s = listRandomCreate(build(v, 3));
    int seen[4] = {0, 0, 0, 0};
    for (int i = 0; i < 3000; i++) {
        int r = listRandomGetRandom(s);
        CHECK(r >= 1 && r <= 3);
        seen[r]++;
    }
    for (int x = 1; x <= 3; x++)
        CHECK(seen[x] > 700);

    /* 单节点 */
    int one[] = {42};
    ListRandom *s1 = listRandomCreate(build(one, 1));
    for (int i = 0; i < 20; i++)
        CHECK_EQ_INT(listRandomGetRandom(s1), 42);

    puts("382. Linked List Random Node: OK");
    return 0;
}