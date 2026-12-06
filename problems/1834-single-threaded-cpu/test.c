#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *getOrder(int **tasks, int tasksSize, int *tasksColSize, int *returnSize);

static void check_case(int **tasks, int n, int *expected)
{
    int col[8] = {2, 2, 2, 2, 2, 2, 2, 2};
    int return_size = -1;
    int *result = getOrder(tasks, n, col, &return_size);
    CHECK_EQ_INT(return_size, n);
    CHECK_INT_ARRAY(result, expected, n);
}

int main(void)
{
    int a1[] = {1, 2};
    int a2[] = {2, 4};
    int a3[] = {3, 2};
    int a4[] = {4, 1};
    int *t1[] = {a1, a2, a3, a4};
    int e1[] = {0, 2, 3, 1};
    check_case(t1, 4, e1);

    int b1[] = {7, 10};
    int b2[] = {7, 12};
    int b3[] = {7, 5};
    int b4[] = {7, 4};
    int b5[] = {7, 2};
    int *t2[] = {b1, b2, b3, b4, b5};
    int e2[] = {4, 3, 2, 0, 1};
    check_case(t2, 5, e2);

    int c1[] = {1, 1};
    int *t3[] = {c1};
    int e3[] = {0};
    check_case(t3, 1, e3);

    int d1[] = {1, 1};
    int d2[] = {2, 2};
    int d3[] = {3, 3};
    int *t4[] = {d1, d2, d3};
    int e4[] = {0, 1, 2};
    check_case(t4, 3, e4);

    puts("1834. Single-Threaded CPU: OK");
    return 0;
}
