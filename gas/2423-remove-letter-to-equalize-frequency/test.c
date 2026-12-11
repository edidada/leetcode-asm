#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool equalFrequency(char *word);

int main(void)
{
    char w1[] = "abcc";
    CHECK(equalFrequency(w1));

    char w2[] = "aazz";
    CHECK(!equalFrequency(w2));

    char w3[] = "bac";
    CHECK(equalFrequency(w3));

    char w4[] = "abbcc";
    CHECK(equalFrequency(w4));

    char w5[] = "a";
    CHECK(equalFrequency(w5));

    char w6[] = "zz";
    CHECK(equalFrequency(w6));

    char w7[] = "abcabc";
    CHECK(!equalFrequency(w7));

    puts("2423. Remove Letter To Equalize Frequency: OK");
    return 0;
}
