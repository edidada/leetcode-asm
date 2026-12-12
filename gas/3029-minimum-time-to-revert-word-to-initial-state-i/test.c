#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimumTimeToInitialState(char *word, int k);

int main(void)
{
    char w1[] = "abacaba";
    CHECK_EQ_INT(minimumTimeToInitialState(w1, 3), 2);

    char w2[] = "abacaba";
    CHECK_EQ_INT(minimumTimeToInitialState(w2, 4), 1);

    char w3[] = "abacaba";
    CHECK_EQ_INT(minimumTimeToInitialState(w3, 7), 1);

    char w4[] = "abcdef";
    CHECK_EQ_INT(minimumTimeToInitialState(w4, 2), 3);

    char w5[] = "aaaa";
    CHECK_EQ_INT(minimumTimeToInitialState(w5, 2), 1);

    puts("3029. Minimum Time to Revert Word to Initial State I: OK");
    return 0;
}
