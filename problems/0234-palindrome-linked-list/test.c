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
    int a1[] = {1, 2, 2, 1};
    struct ListNode p1[4];
    CHECK(isPalindromeList(build(a1, 4, p1)));

    int a2[] = {1, 2};
    struct ListNode p2[2];
    CHECK(!isPalindromeList(build(a2, 2, p2)));

    int a3[] = {1};
    struct ListNode p3[1];
    CHECK(isPalindromeList(build(a3, 1, p3)));

    CHECK(isPalindromeList(NULL));

    int a4[] = {1, 2, 3, 2, 1};
    struct ListNode p4[5];
    CHECK(isPalindromeList(build(a4, 5, p4)));

    int a5[] = {1, 2, 3, 4, 5};
    struct ListNode p5[5];
    CHECK(!isPalindromeList(build(a5, 5, p5)));

    puts("234. Palindrome Linked List: OK");
    return 0;
}
