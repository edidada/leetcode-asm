#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    int a[] = {0};
    int b[] = {1,1,2};
    int c[] = {1,2,4};
    int d[] = {1,2,1};
    CHECK_EQ_INT(subarrayBitwiseORs(a, 1), 1);
    CHECK_EQ_INT(subarrayBitwiseORs(b, 3), 3);
    CHECK_EQ_INT(subarrayBitwiseORs(c, 3), 6);
    CHECK_EQ_INT(subarrayBitwiseORs(d, 3), 3);
    puts("898. Bitwise ORs of Subarrays: OK");
    return 0;
}