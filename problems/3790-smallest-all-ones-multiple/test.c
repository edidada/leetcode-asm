#include <stdbool.h>
#include "test_util.h"

int minAllOneMultiple(int k);

int main(void)
{
    CHECK_EQ_INT(minAllOneMultiple(3), 3);
    CHECK_EQ_INT(minAllOneMultiple(7), 6);
    CHECK_EQ_INT(minAllOneMultiple(2), -1);
    CHECK_EQ_INT(minAllOneMultiple(5), -1);
    CHECK_EQ_INT(minAllOneMultiple(11), 2);

    puts("3790. Smallest All-Ones Multiple: OK");
    return 0;
}