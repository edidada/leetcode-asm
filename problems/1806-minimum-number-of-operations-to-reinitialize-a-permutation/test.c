#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int reinitializePermutation(int n);

int main(void)
{
    CHECK_EQ_INT(reinitializePermutation(2), 1);
    CHECK_EQ_INT(reinitializePermutation(4), 2);
    CHECK_EQ_INT(reinitializePermutation(6), 4);
    CHECK_EQ_INT(reinitializePermutation(8), 3);

    puts("1806. Minimum Number of Operations to Reinitialize a Permutation: OK");
    return 0;
}
