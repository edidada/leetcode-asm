#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countOperations(int num1, int num2);

int main(void)
{
    CHECK_EQ_INT(countOperations(2, 3), 3);
    CHECK_EQ_INT(countOperations(10, 10), 1);
    CHECK_EQ_INT(countOperations(0, 5), 0);
    CHECK_EQ_INT(countOperations(5, 0), 0);
    CHECK_EQ_INT(countOperations(5, 2), 4);
    CHECK_EQ_INT(countOperations(1, 1), 1);
    CHECK_EQ_INT(countOperations(0, 0), 0);

    puts("2169. Count Operations to Obtain Zero: OK");
    return 0;
}
