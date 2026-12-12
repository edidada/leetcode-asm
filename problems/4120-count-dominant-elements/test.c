#include <stdbool.h>
#include "test_util.h"

int countDominantElements(int *nums, int numsSize);

int main(void)
{
    int a[] = {1, 10, 2};
    CHECK_EQ_INT(countDominantElements(a, 3), 1);

    int b[] = {6, 4, 2};
    CHECK_EQ_INT(countDominantElements(b, 3), 2);

    int c[] = {5};
    CHECK_EQ_INT(countDominantElements(c, 1), 1);

    int d[] = {1, 1};
    CHECK_EQ_INT(countDominantElements(d, 2), 2);

    int e[] = {0, 5, 0};
    CHECK_EQ_INT(countDominantElements(e, 3), 1);

    puts("4120. Count Dominant Elements: OK");
    return 0;
}