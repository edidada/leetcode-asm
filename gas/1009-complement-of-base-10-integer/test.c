#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_EQ_INT(bitwiseComplement(5), 2);
    CHECK_EQ_INT(bitwiseComplement(7), 0);
    CHECK_EQ_INT(bitwiseComplement(10), 5);
    CHECK_EQ_INT(bitwiseComplement(0), 1);
    CHECK_EQ_INT(bitwiseComplement(1), 0);
    CHECK_EQ_INT(bitwiseComplement(2), 1);

    puts("1009. Complement of Base 10 Integer: OK");
    return 0;
}
