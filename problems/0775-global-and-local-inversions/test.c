#include <stdbool.h>
#include "test_util.h"

bool isIdealPermutation(int *nums, int numsSize);

int main(void)
{
    int a1[3] = {1,0,2};
    CHECK_EQ_INT(isIdealPermutation(a1, 3) ? 1 : 0, 1);
    int a2[3] = {1,2,0};
    CHECK_EQ_INT(isIdealPermutation(a2, 3) ? 1 : 0, 0);
    int a3[3] = {0,1,2};
    CHECK_EQ_INT(isIdealPermutation(a3, 3) ? 1 : 0, 1);
    int a4[6] = {0,2,1,3,5,4};
    CHECK_EQ_INT(isIdealPermutation(a4, 6) ? 1 : 0, 1);
    int a5[4] = {1,0,3,2};
    CHECK_EQ_INT(isIdealPermutation(a5, 4) ? 1 : 0, 1);
    puts("775. Global and Local Inversions: OK");
    return 0;
}