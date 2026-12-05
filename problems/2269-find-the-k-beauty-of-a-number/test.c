#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int divisorSubstrings(int num, int k);

int main(void)
{
    CHECK_EQ_INT(divisorSubstrings(240, 2), 2);
    CHECK_EQ_INT(divisorSubstrings(430043, 2), 2);
    CHECK_EQ_INT(divisorSubstrings(430043, 3), 1);
    CHECK_EQ_INT(divisorSubstrings(120, 2), 2);
    CHECK_EQ_INT(divisorSubstrings(1234, 2), 0);
    CHECK_EQ_INT(divisorSubstrings(100, 1), 1);
    CHECK_EQ_INT(divisorSubstrings(1, 1), 1);

    puts("2269. Find the K-Beauty of a Number: OK");
    return 0;
}
