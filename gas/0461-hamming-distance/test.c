#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_EQ_INT(hammingDistance(1, 4), 2);
    CHECK_EQ_INT(hammingDistance(3, 1), 1);
    CHECK_EQ_INT(hammingDistance(0, 0), 0);
    CHECK_EQ_INT(hammingDistance(0, 0xFFFFFFFF), 32);
    CHECK_EQ_INT(hammingDistance(93, 73), 2);

    puts("461. Hamming Distance: OK");
    return 0;
}
