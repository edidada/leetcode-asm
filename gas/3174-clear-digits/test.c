#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *clearDigits(char *s);

int main(void)
{
    CHECK_STR_EQ(clearDigits("abc"), "abc");
    CHECK_STR_EQ(clearDigits("cb34"), "");
    CHECK_STR_EQ(clearDigits("a1b2"), "");
    CHECK_STR_EQ(clearDigits("ab12cd3"), "c");

    puts("3174. Clear Digits: OK");
    return 0;
}
