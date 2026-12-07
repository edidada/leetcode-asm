#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long minimumCost(char *s);

int main(void)
{
    char a1[] = "0011";
    CHECK_EQ_INT(minimumCost(a1), 2);

    char a2[] = "010101";
    CHECK_EQ_INT(minimumCost(a2), 9);

    char a3[] = "1";
    CHECK_EQ_INT(minimumCost(a3), 0);

    char a4[] = "10";
    CHECK_EQ_INT(minimumCost(a4), 1);

    char a5[] = "111";
    CHECK_EQ_INT(minimumCost(a5), 0);

    puts("2712. Minimum Cost to Make All Characters Equal: OK");
    return 0;
}
