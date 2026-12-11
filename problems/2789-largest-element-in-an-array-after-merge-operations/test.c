#include "test_util.h"

long long maxArrayValue(int *nums, int numsSize);

int main(void)
{
    int a1[] = {2, 3, 7, 9, 3};
    CHECK_EQ_INT(maxArrayValue(a1, 5), 21);

    int a2[] = {5, 3, 3};
    CHECK_EQ_INT(maxArrayValue(a2, 3), 11);

    int a3[] = {1};
    CHECK_EQ_INT(maxArrayValue(a3, 1), 1);

    puts("2789. Largest Element in an Array after Merge Operations: OK");
    return 0;
}
