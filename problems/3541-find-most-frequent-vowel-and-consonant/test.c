#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxFreqSum(char *s);

int main(void)
{
    CHECK_EQ_INT(maxFreqSum("successes"), 6);
    CHECK_EQ_INT(maxFreqSum("aeiaeia"), 3);
    CHECK_EQ_INT(maxFreqSum("abcde"), 2);
    CHECK_EQ_INT(maxFreqSum("zzzz"), 4);
    CHECK_EQ_INT(maxFreqSum("aaa"), 3);

    puts("3541. Find Most Frequent Vowel and Consonant: OK");
    return 0;
}
