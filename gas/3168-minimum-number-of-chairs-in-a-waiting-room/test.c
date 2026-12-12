#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimumChairs(char *s);

int main(void)
{
    CHECK_EQ_INT(minimumChairs("EEEEEEE"), 7);
    CHECK_EQ_INT(minimumChairs("ELELEEL"), 2);
    CHECK_EQ_INT(minimumChairs("ELEELEELLL"), 3);
    CHECK_EQ_INT(minimumChairs("E"), 1);

    puts("3168. Minimum Number of Chairs in a Waiting Room: OK");
    return 0;
}
