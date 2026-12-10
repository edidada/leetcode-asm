#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countTriples(int n);

int main(void)
{
    CHECK_EQ_INT(countTriples(5), 2);
    CHECK_EQ_INT(countTriples(10), 4);
    CHECK_EQ_INT(countTriples(1), 0);
    CHECK_EQ_INT(countTriples(3), 0);
    CHECK_EQ_INT(countTriples(13), 6);
    CHECK_EQ_INT(countTriples(250), 330);

    puts("1925. Count Square Sum Triples: OK");
    return 0;
}
