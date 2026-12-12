#include <stdbool.h>
#include "test_util.h"

int largestInteger(int n, int s);

int main(void)
{
    CHECK_EQ_INT(largestInteger(2, 9), 90);
    CHECK_EQ_INT(largestInteger(2, 19), -1);
    CHECK_EQ_INT(largestInteger(1, 0), 0);
    CHECK_EQ_INT(largestInteger(3, 9), 900);
    CHECK_EQ_INT(largestInteger(2, 5), 50);

    puts("4000. Largest Integer With Given Digit Sum: OK");
    return 0;
}