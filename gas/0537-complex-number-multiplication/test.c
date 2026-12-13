#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_STR_EQ(complexNumberMultiply("1+1i", "1+1i"), "0+2i");
    CHECK_STR_EQ(complexNumberMultiply("1+-1i", "1+-1i"), "0+-2i");
    CHECK_STR_EQ(complexNumberMultiply("1+1i", "1+-1i"), "2+0i");
    CHECK_STR_EQ(complexNumberMultiply("3+2i", "4+-3i"), "18+-1i");

    puts("537. Complex Number Multiplication: OK");
    return 0;
}