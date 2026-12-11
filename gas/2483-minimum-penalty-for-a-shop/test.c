#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int bestClosingTime(char *customers);

int main(void)
{
    char s1[] = "YYNY";
    CHECK_EQ_INT(bestClosingTime(s1), 2);

    char s2[] = "NNNNN";
    CHECK_EQ_INT(bestClosingTime(s2), 0);

    char s3[] = "YYYY";
    CHECK_EQ_INT(bestClosingTime(s3), 4);

    char s4[] = "YN";
    CHECK_EQ_INT(bestClosingTime(s4), 1);

    char s5[] = "Y";
    CHECK_EQ_INT(bestClosingTime(s5), 1);

    char s6[] = "N";
    CHECK_EQ_INT(bestClosingTime(s6), 0);

    char s7[] = "NYYN";
    CHECK_EQ_INT(bestClosingTime(s7), 3);

    puts("2483. Minimum Penalty for a Shop: OK");
    return 0;
}
