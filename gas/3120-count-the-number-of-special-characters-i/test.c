#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numberOfSpecialChars(char *word);

int main(void)
{
    CHECK_EQ_INT(numberOfSpecialChars("aaAbcBC"), 3);
    CHECK_EQ_INT(numberOfSpecialChars("abc"), 0);
    CHECK_EQ_INT(numberOfSpecialChars("abBCab"), 1);
    CHECK_EQ_INT(numberOfSpecialChars("cCceDC"), 1);

    puts("3120. Count the Number of Special Characters I: OK");
    return 0;
}
