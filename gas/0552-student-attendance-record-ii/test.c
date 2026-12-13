#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    CHECK_EQ_INT(checkRecordII(1), 3);
    CHECK_EQ_INT(checkRecordII(2), 8);
    CHECK_EQ_INT(checkRecordII(3), 19);
    CHECK_EQ_INT(checkRecordII(4), 43);
    CHECK_EQ_INT(checkRecordII(5), 94);
    CHECK_EQ_INT(checkRecordII(10101), 183236316);
    puts("552. Student Attendance Record II: OK");
    return 0;
}