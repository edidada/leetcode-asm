#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int mostFrequent(int *nums, int numsSize, int key);

int main(void)
{
    int a1[] = {1, 100, 200, 1, 100};
    CHECK_EQ_INT(mostFrequent(a1, 5, 1), 100);

    int a2[] = {2, 2, 2, 2, 3};
    CHECK_EQ_INT(mostFrequent(a2, 5, 2), 2);

    int a3[] = {2, 1, 1, 2, 2, 2};
    CHECK_EQ_INT(mostFrequent(a3, 6, 2), 2);

    int a4[] = {1, 2, 3, 1, 2};
    CHECK_EQ_INT(mostFrequent(a4, 5, 1), 2);

    int a5[] = {1, 1, 1};
    CHECK_EQ_INT(mostFrequent(a5, 3, 1), 1);

    int a6[] = {1, 1000, 1, 1000, 1, 1000};
    CHECK_EQ_INT(mostFrequent(a6, 6, 1), 1000);

    puts("2190. Most Frequent Number Following Key In an Array: OK");
    return 0;
}
