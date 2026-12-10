#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countElements(int *nums, int numsSize);

int main(void)
{
    int a1[] = {11, 7, 2, 15};
    CHECK_EQ_INT(countElements(a1, 4), 2);

    int a2[] = {-3, 3, 3, 90};
    CHECK_EQ_INT(countElements(a2, 4), 2);

    int a3[] = {1, 1, 1};
    CHECK_EQ_INT(countElements(a3, 3), 0);

    int a4[] = {5};
    CHECK_EQ_INT(countElements(a4, 1), 0);

    int a5[] = {-5, -5, 0, 5, 5};
    CHECK_EQ_INT(countElements(a5, 5), 1);

    int a6[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(countElements(a6, 5), 3);

    puts("2148. Count Elements With Strictly Smaller and Greater Elements: OK");
    return 0;
}
