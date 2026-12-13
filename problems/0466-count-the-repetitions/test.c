#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    CHECK_EQ_INT(getMaxRepetitions("acb", 4, "ab", 2), 2);
    CHECK_EQ_INT(getMaxRepetitions("acb", 1, "acb", 1), 1);
    CHECK_EQ_INT(getMaxRepetitions("a", 0, "a", 1), 0);
    CHECK_EQ_INT(getMaxRepetitions("aaa", 3, "aa", 1), 4);
    CHECK_EQ_INT(getMaxRepetitions("a", 1, "a", 1), 1);
    puts("466. Count The Repetitions: OK");
    return 0;
}