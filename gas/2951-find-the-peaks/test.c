#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *findPeaks(int *mountain, int mountainSize, int *returnSize);

static void check_case(int *mountain, int n, const int *expected, int expected_n)
{
    int return_size = -1;
    int *result = findPeaks(mountain, n, &return_size);
    CHECK_EQ_INT(return_size, expected_n);
    CHECK(result != NULL);
    CHECK_INT_ARRAY(result, expected, expected_n);
}

int main(void)
{
    int a1[] = {1, 4, 3, 8, 5};
    int e1[] = {1, 3};
    check_case(a1, 5, e1, 2);

    int a2[] = {2, 4, 4};
    check_case(a2, 3, NULL, 0);

    int a3[] = {1, 2, 3};
    check_case(a3, 3, NULL, 0);

    int a4[] = {10, 20, 15};
    int e4[] = {1};
    check_case(a4, 3, e4, 1);

    int a5[] = {1, 2};
    check_case(a5, 2, NULL, 0);

    int a6[] = {5, 1, 5, 1, 5};
    int e6[] = {2};
    check_case(a6, 5, e6, 1);

    puts("2951. Find the Peaks: OK");
    return 0;
}
