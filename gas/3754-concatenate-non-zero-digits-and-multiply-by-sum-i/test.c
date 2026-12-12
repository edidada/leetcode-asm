#include <stdbool.h>
#include "test_util.h"

long long sumAndMultiply(int n);

int main(void)
{
    CHECK_EQ_INT(sumAndMultiply(10203004), 12340);
    CHECK_EQ_INT(sumAndMultiply(1000), 1);
    CHECK_EQ_INT(sumAndMultiply(0), 0);
    CHECK_EQ_INT(sumAndMultiply(111), 333);
    CHECK_EQ_INT(sumAndMultiply(9), 81);

    puts("3754. Concatenate Non-Zero Digits and Multiply by Sum I: OK");
    return 0;
}
