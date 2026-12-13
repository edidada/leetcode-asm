#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    CHECK_STR_EQ(decodeAtIndex("leet2code3", 10), "o");
    CHECK_STR_EQ(decodeAtIndex("ha22", 5), "h");
    CHECK_STR_EQ(decodeAtIndex("a2345678999999999999999", 1), "a");
    CHECK_STR_EQ(decodeAtIndex("abc", 3), "c");
    puts("880. Decoded String at Index: OK");
    return 0;
}