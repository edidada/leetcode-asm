#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numberOfCuts(int n);

int main(void)
{
    CHECK_EQ_INT(numberOfCuts(1), 0);
    CHECK_EQ_INT(numberOfCuts(2), 2);
    CHECK_EQ_INT(numberOfCuts(3), 3);
    CHECK_EQ_INT(numberOfCuts(4), 4);
    CHECK_EQ_INT(numberOfCuts(5), 5);
    CHECK_EQ_INT(numberOfCuts(100), 100);

    puts("2481. Minimum Cuts to Divide a Circle: OK");
    return 0;
}
