#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    int b1[] = {1, 3, 2, 2, 2, 3, 4, 3, 1};
    int b2[] = {1, 1, 1};
    int b3[] = {1};
    int b4[] = {1, 2, 1, 2, 1};
    CHECK_EQ_INT(removeBoxes(b1, 9), 23);
    CHECK_EQ_INT(removeBoxes(b2, 3), 9);
    CHECK_EQ_INT(removeBoxes(b3, 1), 1);
    CHECK_EQ_INT(removeBoxes(b4, 5), 11);
    puts("546. Remove Boxes: OK");
    return 0;
}