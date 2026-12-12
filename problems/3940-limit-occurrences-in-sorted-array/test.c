#include <stdbool.h>
#include "test_util.h"

int *limitOccurrences(int *nums, int numsSize, int k, int *returnSize);

int main(void)
{
    int a[] = {1, 1, 1, 2, 2, 3};
    int n1 = 0;
    int *r1 = limitOccurrences(a, 6, 2, &n1);
    int e1[] = {1, 1, 2, 2, 3};
    CHECK_EQ_INT(n1, 5);
    CHECK_INT_ARRAY(r1, e1, 5);

    int b[] = {1, 2, 2, 2, 2};
    int n2 = 0;
    int *r2 = limitOccurrences(b, 5, 1, &n2);
    int e2[] = {1, 2};
    CHECK_EQ_INT(n2, 2);
    CHECK_INT_ARRAY(r2, e2, 2);

    int c[] = {4, 4, 4};
    int n3 = 0;
    int *r3 = limitOccurrences(c, 3, 3, &n3);
    int e3[] = {4, 4, 4};
    CHECK_EQ_INT(n3, 3);
    CHECK_INT_ARRAY(r3, e3, 3);

    puts("3940. Limit Occurrences in Sorted Array: OK");
    return 0;
}