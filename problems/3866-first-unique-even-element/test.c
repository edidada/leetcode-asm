#include <stdbool.h>
#include "test_util.h"

int firstUniqueEven(int *nums, int numsSize);

int main(void)
{
    int a[] = {3, 4, 2, 5, 4, 6};
    CHECK_EQ_INT(firstUniqueEven(a, 6), 2);
    int b[] = {1, 2, 2, 3};
    CHECK_EQ_INT(firstUniqueEven(b, 4), -1);
    int c[] = {7, 7, 8};
    CHECK_EQ_INT(firstUniqueEven(c, 3), 8);
    int d[] = {2, 2};
    CHECK_EQ_INT(firstUniqueEven(d, 2), -1);
    int e[] = {4, 4, 6, 6, 10};
    CHECK_EQ_INT(firstUniqueEven(e, 5), 10);

    puts("3866. First Unique Even Element: OK");
    return 0;
}