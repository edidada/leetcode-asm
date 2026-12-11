#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

long long minimumReplacement(int *nums, int numsSize);

int main(void)
{
    int a1[] = {3, 9, 3};
    CHECK_EQ_INT(minimumReplacement(a1, 3), 2);

    int a2[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(minimumReplacement(a2, 5), 0);

    int a3[] = {5, 3, 1};
    CHECK_EQ_INT(minimumReplacement(a3, 3), 6);

    int a4[] = {2, 2, 2};
    CHECK_EQ_INT(minimumReplacement(a4, 3), 0);

    int a5[] = {4, 2};
    CHECK_EQ_INT(minimumReplacement(a5, 2), 1);

    int a6[] = {3, 10};
    CHECK_EQ_INT(minimumReplacement(a6, 2), 0);

    puts("2366. Minimum Replacements to Sort the Array: OK");
    return 0;
}
