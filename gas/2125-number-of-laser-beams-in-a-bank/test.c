#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numberOfBeams(char **bank, int bankSize);

int main(void)
{
    char *b1[] = {"011001", "000000", "010100", "001000"};
    CHECK_EQ_INT(numberOfBeams(b1, 4), 8);

    char *b2[] = {"000", "111", "000"};
    CHECK_EQ_INT(numberOfBeams(b2, 3), 0);

    char *b3[] = {"111", "111", "111"};
    CHECK_EQ_INT(numberOfBeams(b3, 3), 18);

    char *b4[] = {"1", "1"};
    CHECK_EQ_INT(numberOfBeams(b4, 2), 1);

    puts("2125. Number of Laser Beams in a Bank: OK");
    return 0;
}
