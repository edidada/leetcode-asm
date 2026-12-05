#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numberOfMatches(int n);

int main(void)
{
    CHECK_EQ_INT(numberOfMatches(7), 6);
    CHECK_EQ_INT(numberOfMatches(1), 0);
    CHECK_EQ_INT(numberOfMatches(2), 1);
    CHECK_EQ_INT(numberOfMatches(3), 2);
    CHECK_EQ_INT(numberOfMatches(14), 13);
    CHECK_EQ_INT(numberOfMatches(100), 99);

    puts("1688. Count of Matches in Tournament: OK");
    return 0;
}
