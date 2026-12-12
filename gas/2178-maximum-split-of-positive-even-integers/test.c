#include "test_util.h"

long long *maximumEvenSplit(long long finalSum, int *returnSize);

int main(void)
{
    int rs = 0;
    long long *r = maximumEvenSplit(12, &rs);
    CHECK_EQ_INT(rs, 3);
    int e1[] = {2, 4, 6};
    for (int i = 0; i < 3; ++i)
        CHECK_EQ_INT(r[i], e1[i]);

    r = maximumEvenSplit(7, &rs);
    CHECK_EQ_INT(rs, 0);

    r = maximumEvenSplit(28, &rs);
    CHECK_EQ_INT(rs, 4);
    long long sum = 0;
    for (int i = 0; i < rs; ++i) {
        CHECK_EQ_INT(r[i] % 2, 0);
        sum += r[i];
    }
    CHECK_EQ_INT(sum, 28);

    r = maximumEvenSplit(2, &rs);
    CHECK_EQ_INT(rs, 1);
    CHECK_EQ_INT(r[0], 2);

    puts("2178. Maximum Split of Positive Even Integers: OK");
    return 0;
}
