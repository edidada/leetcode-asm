#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minSwapsBalanced(char *s);

int main(void)
{
    CHECK_EQ_INT(minSwapsBalanced("[]"), 0);
    CHECK_EQ_INT(minSwapsBalanced("][]["), 1);
    CHECK_EQ_INT(minSwapsBalanced("]]][[["), 2);
    CHECK_EQ_INT(minSwapsBalanced("[][]"), 0);
    CHECK_EQ_INT(minSwapsBalanced("[[[]]]"), 0);
    CHECK_EQ_INT(minSwapsBalanced("[]][]["), 1);

    puts("1963. Minimum Number of Swaps to Make the String Balanced: OK");
    return 0;
}
