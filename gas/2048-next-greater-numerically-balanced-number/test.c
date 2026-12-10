#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int nextBeautifulNumber(int n);

int main(void)
{
    CHECK_EQ_INT(nextBeautifulNumber(1), 22);
    CHECK_EQ_INT(nextBeautifulNumber(20), 22);
    CHECK_EQ_INT(nextBeautifulNumber(99), 122);
    CHECK_EQ_INT(nextBeautifulNumber(1000), 1333);
    CHECK_EQ_INT(nextBeautifulNumber(1000000), 1224444);

    puts("2048. Next Greater Numerically Balanced Number: OK");
    return 0;
}
