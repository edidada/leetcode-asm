#include "test_util.h"

int numberOfSets(int n, int k);

int main(void)
{
    CHECK_EQ_INT(numberOfSets(4, 2), 5);
    CHECK_EQ_INT(numberOfSets(3, 1), 3);
    CHECK_EQ_INT(numberOfSets(30, 7), 796297179);
    CHECK_EQ_INT(numberOfSets(5, 3), 7);
    puts("1621. Number of Sets of K Non-Overlapping Line Segments: OK");
    return 0;
}
