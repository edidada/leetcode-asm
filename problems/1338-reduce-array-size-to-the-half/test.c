#include <stdbool.h>
#include "test_util.h"

int minSetSize(int *arr, int arrSize);

int main(void)
{
    int a1[10] = {3, 3, 3, 3, 5, 5, 5, 2, 2, 7};
    CHECK_EQ_INT(minSetSize(a1, 10), 2);

    int a2[6] = {7, 7, 7, 7, 7, 7};
    CHECK_EQ_INT(minSetSize(a2, 6), 1);

    int a3[4] = {1, 2, 3, 4};
    CHECK_EQ_INT(minSetSize(a3, 4), 2);

    int a4[9] = {3, 3, 3, 3, 5, 5, 5, 2, 2};
    CHECK_EQ_INT(minSetSize(a4, 9), 2);

    puts("1338. Reduce Array Size to The Half: OK");
    return 0;
}