#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *rearrangeArray(int *nums, int numsSize, int *returnSize);

static int cmp_int(const void *a, const void *b)
{
    int x = *(const int *)a;
    int y = *(const int *)b;
    return (x > y) - (x < y);
}

static void check_case(int *nums, int n)
{
    int in_copy[64];
    int out_copy[64];
    int return_size = -1;

    int *out = rearrangeArray(nums, n, &return_size);
    CHECK_EQ_INT(return_size, n);
    CHECK(out != NULL);

    for (int i = 0; i < n; ++i) {
        in_copy[i] = nums[i];
        out_copy[i] = out[i];
    }

    for (int i = 1; i + 1 < n; ++i) {
        long long twice = 2LL * out_copy[i];
        long long sum = (long long)out_copy[i - 1] + out_copy[i + 1];
        CHECK(twice != sum);
    }

    qsort(in_copy, (size_t)n, sizeof(int), cmp_int);
    qsort(out_copy, (size_t)n, sizeof(int), cmp_int);
    for (int i = 0; i < n; ++i)
        CHECK_EQ_INT(out_copy[i], in_copy[i]);
}

int main(void)
{
    int a1[] = {1, 2, 3, 4};
    check_case(a1, 4);

    int a2[] = {6, 2, 0, 9, 7};
    check_case(a2, 5);

    int a3[] = {1, 2, 3};
    check_case(a3, 3);

    int a4[] = {1};
    check_case(a4, 1);

    int a5[] = {2, 5};
    check_case(a5, 2);

    puts("1968. Array With Elements Not Equal to Average of Neighbors: OK");
    return 0;
}
