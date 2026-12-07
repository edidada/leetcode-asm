#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int secondsToRemoveOccurrences(char *s);

int main(void)
{
    char a1[] = "0110101";
    CHECK_EQ_INT(secondsToRemoveOccurrences(a1), 4);

    char a2[] = "11100";
    CHECK_EQ_INT(secondsToRemoveOccurrences(a2), 0);

    char a3[] = "001011";
    CHECK_EQ_INT(secondsToRemoveOccurrences(a3), 4);

    char a4[] = "01";
    CHECK_EQ_INT(secondsToRemoveOccurrences(a4), 1);

    char a5[] = "0";
    CHECK_EQ_INT(secondsToRemoveOccurrences(a5), 0);

    char a6[] = "011";
    CHECK_EQ_INT(secondsToRemoveOccurrences(a6), 2);

    puts("2380. Time Needed to Rearrange a Binary String: OK");
    return 0;
}
