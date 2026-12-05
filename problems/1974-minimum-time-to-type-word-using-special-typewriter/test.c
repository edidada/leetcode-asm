#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int minTimeToType(char *word);

int main(void)
{
    char w1[] = "abc";
    CHECK_EQ_INT(minTimeToType(w1), 5);

    char w2[] = "bza";
    CHECK_EQ_INT(minTimeToType(w2), 7);

    char w3[] = "zjpc";
    CHECK_EQ_INT(minTimeToType(w3), 34);

    char w4[] = "a";
    CHECK_EQ_INT(minTimeToType(w4), 1);

    char w5[] = "z";
    CHECK_EQ_INT(minTimeToType(w5), 2);

    char w6[] = "aa";
    CHECK_EQ_INT(minTimeToType(w6), 2);

    puts("1974. Minimum Time to Type Word Using Special Typewriter: OK");
    return 0;
}
