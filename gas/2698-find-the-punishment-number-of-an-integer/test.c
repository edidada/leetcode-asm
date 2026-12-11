#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int punishmentNumber(int n);

int main(void)
{
    CHECK_EQ_INT(punishmentNumber(1), 1);
    CHECK_EQ_INT(punishmentNumber(9), 82);
    CHECK_EQ_INT(punishmentNumber(10), 182);
    CHECK_EQ_INT(punishmentNumber(36), 1478);
    CHECK_EQ_INT(punishmentNumber(37), 1478);

    int sum = 0;
    for (int i = 1; i <= 10; ++i) {
        int sq = i * i;
        if (i == 1 || i == 9 || i == 10) {
            sum += sq;
        }
    }
    CHECK_EQ_INT(sum, 182);

    puts("2698. Find the Punishment Number of an Integer: OK");
    return 0;
}
