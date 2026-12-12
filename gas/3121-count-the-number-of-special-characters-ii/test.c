#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int numberOfSpecialChars(char *word);

int main(void)
{
    CHECK_EQ_INT(numberOfSpecialChars("aaAbcBC"), 3);
    CHECK_EQ_INT(numberOfSpecialChars("abc"), 0);
    CHECK_EQ_INT(numberOfSpecialChars("aAbB"), 2);
    CHECK_EQ_INT(numberOfSpecialChars("ABab"), 0);
    CHECK_EQ_INT(numberOfSpecialChars("abBCab"), 0);

    puts("3121. Count the Number of Special Characters II: OK");
    return 0;
}
