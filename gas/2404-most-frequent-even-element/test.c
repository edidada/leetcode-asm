#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int mostFrequentEven(int *nums, int numsSize);

int main(void)
{
    int a1[] = {0, 1, 2, 2, 4, 4, 1};
    CHECK_EQ_INT(mostFrequentEven(a1, 7), 2);

    int a2[] = {4, 4, 4, 9, 2, 4};
    CHECK_EQ_INT(mostFrequentEven(a2, 6), 4);

    int a3[] = {29, 47, 21, 41, 13, 37, 25, 7};
    CHECK_EQ_INT(mostFrequentEven(a3, 8), -1);

    int a4[] = {0, 0, 0};
    CHECK_EQ_INT(mostFrequentEven(a4, 3), 0);

    int a5[] = {2, 2, 4, 4};
    CHECK_EQ_INT(mostFrequentEven(a5, 4), 2);

    int a6[] = {1, 3, 5};
    CHECK_EQ_INT(mostFrequentEven(a6, 3), -1);

    int a7[] = {6, 6, 12, 12, 12};
    CHECK_EQ_INT(mostFrequentEven(a7, 5), 12);

    puts("2404. Most Frequent Even Element: OK");
    return 0;
}
