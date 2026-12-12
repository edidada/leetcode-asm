#include "test_util.h"

long long *resultArray(int *nums, int numsSize, int k, int *returnSize);

int main(void)
{
    int a1[] = {1, 2, 3, 4, 5};
    int n1 = 0;
    long long *r1 = resultArray(a1, 5, 3, &n1);
    long long e1[] = {9, 2, 4};
    CHECK_EQ_INT(n1, 3);
    for (int i = 0; i < 3; ++i) CHECK_EQ_INT(r1[i], e1[i]);

    int a2[] = {1, 2, 4, 8, 16, 32};
    int n2 = 0;
    long long *r2 = resultArray(a2, 6, 4, &n2);
    long long e2[] = {18, 1, 2, 0};
    CHECK_EQ_INT(n2, 4);
    for (int i = 0; i < 4; ++i) CHECK_EQ_INT(r2[i], e2[i]);

    int a3[] = {1, 1, 2, 1, 1};
    int n3 = 0;
    long long *r3 = resultArray(a3, 5, 2, &n3);
    long long e3[] = {9, 6};
    CHECK_EQ_INT(n3, 2);
    for (int i = 0; i < 2; ++i) CHECK_EQ_INT(r3[i], e3[i]);

    puts("3524. Find X Value of Array I: OK");
    return 0;
}
