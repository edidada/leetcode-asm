#include "test_util.h"

struct ListNode {
    int val;
    struct ListNode *next;
};

struct ListNode *modifiedList(int *nums, int numsSize, struct ListNode *head);

int main(void)
{
    struct ListNode n5 = {5, NULL};
    struct ListNode n4 = {4, &n5};
    struct ListNode n3 = {3, &n4};
    struct ListNode n2 = {2, &n3};
    struct ListNode n1 = {1, &n2};
    int nums1[] = {1, 2, 3};
    struct ListNode *r = modifiedList(nums1, 3, &n1);
    CHECK(r != NULL && r->val == 4 && r->next != NULL && r->next->val == 5 && r->next->next == NULL);

    struct ListNode m6 = {2, NULL};
    struct ListNode m5 = {1, &m6};
    struct ListNode m4 = {2, &m5};
    struct ListNode m3 = {1, &m4};
    struct ListNode m2 = {2, &m3};
    struct ListNode m1 = {1, &m2};
    int nums2[] = {1};
    struct ListNode *s = modifiedList(nums2, 1, &m1);
    CHECK(s != NULL && s->val == 2 && s->next->val == 2 && s->next->next->val == 2 && s->next->next->next == NULL);

    struct ListNode k2 = {3, NULL};
    struct ListNode k1 = {1, &k2};
    int nums3[] = {5};
    struct ListNode *t = modifiedList(nums3, 1, &k1);
    CHECK(t != NULL && t->val == 1 && t->next->val == 3 && t->next->next == NULL);

    puts("3217. Delete Nodes From Linked List Present in Array: OK");
    return 0;
}
