#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numPrimeArrangements(int n);

int main(void)
{
    CHECK_EQ_INT(numPrimeArrangements(1), 1);
    CHECK_EQ_INT(numPrimeArrangements(2), 1);
    CHECK_EQ_INT(numPrimeArrangements(3), 2);
    CHECK_EQ_INT(numPrimeArrangements(5), 12);
    CHECK_EQ_INT(numPrimeArrangements(10), 17280);
    CHECK_EQ_INT(numPrimeArrangements(20), 344376809);
    CHECK_EQ_INT(numPrimeArrangements(100), 682289015);

    puts("1175. Prime Arrangements: OK");
    return 0;
}
