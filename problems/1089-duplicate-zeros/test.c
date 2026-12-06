#include "test_util.h"

void duplicateZeros(int *arr, int arrSize);

int main(void)
{
    int a1[] = {1, 0, 2, 3, 0, 4, 5, 0};
    int e1[] = {1, 0, 0, 2, 3, 0, 0, 4};
    duplicateZeros(a1, 8);
    CHECK_INT_ARRAY(a1, e1, 8);

    int a2[] = {1, 2, 3};
    int e2[] = {1, 2, 3};
    duplicateZeros(a2, 3);
    CHECK_INT_ARRAY(a2, e2, 3);

    int a3[] = {0, 0, 0};
    int e3[] = {0, 0, 0};
    duplicateZeros(a3, 3);
    CHECK_INT_ARRAY(a3, e3, 3);

    int a4[] = {8, 0, 1};
    int e4[] = {8, 0, 0};
    duplicateZeros(a4, 3);
    CHECK_INT_ARRAY(a4, e4, 3);

    puts("1089. Duplicate Zeros: OK");
    return 0;
}
