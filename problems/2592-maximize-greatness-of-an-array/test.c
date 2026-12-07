#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maximizeGreatness(int *nums, int numsSize);

int main(void)
{
    int a[] = {1, 3, 5, 2, 1, 3, 1};
    CHECK_EQ_INT(maximizeGreatness(a, 7), 4);

    int b[] = {1, 2, 3, 4};
    CHECK_EQ_INT(maximizeGreatness(b, 4), 3);

    int c[] = {1, 1, 1, 1};
    CHECK_EQ_INT(maximizeGreatness(c, 4), 0);

    int d[] = {5};
    CHECK_EQ_INT(maximizeGreatness(d, 1), 0);

    int e[] = {1, 2};
    CHECK_EQ_INT(maximizeGreatness(e, 2), 1);

    puts("2592. Maximize Greatness of an Array: OK");
    return 0;
}
