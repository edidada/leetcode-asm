#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int subtractProductAndSum(int n);

int main(void)
{
    CHECK_EQ_INT(subtractProductAndSum(234), 15);
    CHECK_EQ_INT(subtractProductAndSum(4421), 21);
    CHECK_EQ_INT(subtractProductAndSum(1), 0);
    CHECK_EQ_INT(subtractProductAndSum(10), -1);
    CHECK_EQ_INT(subtractProductAndSum(999), 702);
    CHECK_EQ_INT(subtractProductAndSum(1000), -1);
    CHECK_EQ_INT(subtractProductAndSum(705), -12);
    CHECK_EQ_INT(subtractProductAndSum(12345), 105);

    puts("1281. Subtract the Product and Sum of Digits of an Integer: OK");
    return 0;
}
