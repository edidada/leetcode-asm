#include "test_util.h"

long long sumAndMultiply(int n);

int main(void)
{
    CHECK_EQ_INT(sumAndMultiply(10203004), 12340);
    CHECK_EQ_INT(sumAndMultiply(1000), 1);
    CHECK_EQ_INT(sumAndMultiply(0), 0);

    puts("3754. Sum and Multiply: OK");
    return 0;
}
