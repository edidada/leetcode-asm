#include "leetcode.h"
#include "test_util.h"

int preimageSizeFZF(int k);

int main(void)
{
    CHECK_EQ_INT(preimageSizeFZF(0), 5);
    CHECK_EQ_INT(preimageSizeFZF(1), 5);
    CHECK_EQ_INT(preimageSizeFZF(3), 5);
    CHECK_EQ_INT(preimageSizeFZF(5), 0);
    CHECK_EQ_INT(preimageSizeFZF(30), 0);
    CHECK_EQ_INT(preimageSizeFZF(1000000000), 5);

    puts("793. Preimage Size of Factorial Zeroes Function: OK");
    return 0;
}
