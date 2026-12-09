#include <stdbool.h>
#include "test_util.h"

long long *sumOfThree(long long num, int *returnSize);

int main(void)
{
    int rs = 0;
    long long *r = sumOfThree(33, &rs);
    CHECK_EQ_INT(rs, 3);
    CHECK(r[0] == 10);
    CHECK(r[1] == 11);
    CHECK(r[2] == 12);

    int rs2 = 0;
    long long *r2 = sumOfThree(4, &rs2);
    CHECK_EQ_INT(rs2, 0);

    int rs3 = 0;
    long long *r3 = sumOfThree(0, &rs3);
    CHECK_EQ_INT(rs3, 3);
    CHECK(r3[0] == -1);
    CHECK(r3[1] == 0);
    CHECK(r3[2] == 1);

    int rs4 = 0;
    long long *r4 = sumOfThree(999999999999999LL, &rs4);
    CHECK_EQ_INT(rs4, 3);
    CHECK(r4[1] == 333333333333333LL);

    puts("2177. Find Three Consecutive Integers That Sum to a Given Number: OK");
    return 0;
}