#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long minimalKSum(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {1, 4, 25, 10, 25};
    CHECK_EQ_INT(minimalKSum(a1, 5, 2), 5);

    int a2[] = {5, 6};
    CHECK_EQ_INT(minimalKSum(a2, 2, 6), 25);

    int a3[] = {1};
    CHECK_EQ_INT(minimalKSum(a3, 1, 1), 2);

    int a4[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(minimalKSum(a4, 5, 5), 40);

    int a5[] = {1000000000};
    CHECK_EQ_INT(minimalKSum(a5, 1, 3), 6);

    int a6[] = {5, 6};
    CHECK_EQ_INT(minimalKSum(a6, 2, 1), 1);

    puts("2195. Append K Integers With Minimal Sum: OK");
    return 0;
}
