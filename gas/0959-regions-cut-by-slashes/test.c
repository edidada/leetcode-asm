#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    char *a[] = {" /", "/ "};
    char *b[] = {" /", "  "};
    char *c[] = {"/\\", "\\/"};
    CHECK_EQ_INT(regionsBySlashes(a, 2), 2);
    CHECK_EQ_INT(regionsBySlashes(b, 2), 1);
    CHECK_EQ_INT(regionsBySlashes(c, 2), 5);
    puts("959. Regions Cut By Slashes: OK");
    return 0;
}