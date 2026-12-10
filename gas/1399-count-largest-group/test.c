#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countLargestGroup(int n);

int main(void)
{
    CHECK_EQ_INT(countLargestGroup(1), 1);
    CHECK_EQ_INT(countLargestGroup(2), 2);
    CHECK_EQ_INT(countLargestGroup(13), 4);
    CHECK_EQ_INT(countLargestGroup(15), 6);
    CHECK_EQ_INT(countLargestGroup(24), 5);
    CHECK_EQ_INT(countLargestGroup(100), 1);
    CHECK_EQ_INT(countLargestGroup(1000), 2);

    puts("1399. Count Largest Group: OK");
    return 0;
}
