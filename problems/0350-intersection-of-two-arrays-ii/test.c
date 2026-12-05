#include "leetcode.h"
#include "test_util.h"

static int cmp_int(const void *a, const void *b)
{
    int x = *(const int *)a;
    int y = *(const int *)b;
    return (x > y) - (x < y);
}

static void check_case(int *a, int na, int *b, int nb, int *expected, int expected_n)
{
    int return_size = -1;
    int *result = intersect(a, na, b, nb, &return_size);
    CHECK_EQ_INT(return_size, expected_n);
    qsort(result, (size_t)return_size, sizeof(*result), cmp_int);
    CHECK_INT_ARRAY(result, expected, expected_n);
}

int main(void)
{
    int a1[] = {1, 2, 2, 1};
    int b1[] = {2, 2};
    int e1[] = {2, 2};
    check_case(a1, 4, b1, 2, e1, 2);

    int a2[] = {4, 9, 5};
    int b2[] = {9, 4, 9, 8, 4};
    int e2[] = {4, 9};
    check_case(a2, 3, b2, 5, e2, 2);

    int a3[] = {1, 2, 3};
    int b3[] = {4, 5, 6};
    int e3[] = {0};
    check_case(a3, 3, b3, 3, e3, 0);

    int a4[] = {0, 0, 1};
    int b4[] = {0, 0, 0};
    int e4[] = {0, 0};
    check_case(a4, 3, b4, 3, e4, 2);

    puts("350. Intersection of Two Arrays II: OK");
    return 0;
}
