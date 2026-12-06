#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int minPartitions(char *n);

int main(void)
{
    CHECK_EQ_INT(minPartitions("32"), 3);
    CHECK_EQ_INT(minPartitions("82734"), 8);
    CHECK_EQ_INT(minPartitions("27346209830709182346"), 9);
    CHECK_EQ_INT(minPartitions("1"), 1);

    puts("1689. Partitioning Into Minimum Number Of Deci-Binary Numbers: OK");
    return 0;
}
