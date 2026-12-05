#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int reverseDegree(char *s);

int main(void)
{
    CHECK_EQ_INT(reverseDegree("abc"), 148);
    CHECK_EQ_INT(reverseDegree("zaza"), 160);
    CHECK_EQ_INT(reverseDegree("a"), 26);
    CHECK_EQ_INT(reverseDegree("z"), 1);
    CHECK_EQ_INT(reverseDegree("za"), 53);

    puts("3498. Reverse Degree of a String: OK");
    return 0;
}
