#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *arrayChange(int *nums, int numsSize, int **operations,
                 int operationsSize, int *operationsColSize, int *returnSize);

static void check_case(int *nums, int n, int **ops, int op_size, int *expected)
{
    int col[] = {2, 2, 2, 2};
    int return_size = -1;
    int *result = arrayChange(nums, n, ops, op_size, col, &return_size);
    CHECK_EQ_INT(return_size, n);
    CHECK_INT_ARRAY(result, expected, n);
}

int main(void)
{
    int n1[] = {1, 2, 4, 6};
    int o1[][2] = {{1, 3}, {4, 7}, {6, 1}};
    int *p1[] = {o1[0], o1[1], o1[2]};
    int e1[] = {3, 2, 7, 1};
    check_case(n1, 4, p1, 3, e1);

    int n2[] = {1, 2};
    int o2[][2] = {{1, 3}, {2, 1}, {3, 4}};
    int *p2[] = {o2[0], o2[1], o2[2]};
    int e2[] = {4, 1};
    check_case(n2, 2, p2, 3, e2);

    int n3[] = {5};
    int o3[][2] = {{5, 10}};
    int *p3[] = {o3[0]};
    int e3[] = {10};
    check_case(n3, 1, p3, 1, e3);

    int n4[] = {1, 2, 3};
    int o4[][2] = {{1, 10}, {2, 1}};
    int *p4[] = {o4[0], o4[1]};
    int e4[] = {10, 1, 3};
    check_case(n4, 3, p4, 2, e4);

    puts("2295. Replace Elements in an Array: OK");
    return 0;
}
