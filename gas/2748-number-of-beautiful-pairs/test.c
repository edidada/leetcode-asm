#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countBeautifulPairs(int *nums, int numsSize);

int main(void)
{
    int a1[] = {2, 5, 1, 4};
    CHECK_EQ_INT(countBeautifulPairs(a1, 4), 5);

    int a2[] = {11, 21, 12};
    CHECK_EQ_INT(countBeautifulPairs(a2, 3), 2);

    int a3[] = {1, 2, 3};
    CHECK_EQ_INT(countBeautifulPairs(a3, 3), 3);

    int a4[] = {5};
    CHECK_EQ_INT(countBeautifulPairs(a4, 1), 0);

    int a5[] = {10, 20, 30};
    CHECK_EQ_INT(countBeautifulPairs(a5, 3), 2);

    int a6[] = {1, 1, 1};
    CHECK_EQ_INT(countBeautifulPairs(a6, 3), 3);

    puts("2748. Number of Beautiful Pairs: OK");
    return 0;
}
