#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK(judgeSquareSum(5));
    CHECK(!judgeSquareSum(3));
    CHECK(judgeSquareSum(4));
    CHECK(judgeSquareSum(2));
    CHECK(judgeSquareSum(0));
    CHECK(!judgeSquareSum(6));
    CHECK(judgeSquareSum(100000000));

    puts("633. Sum of Square Numbers: OK");
    return 0;
}
