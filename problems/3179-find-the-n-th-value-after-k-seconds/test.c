#include "test_util.h"

int valueAfterKSeconds(int n, int k);

int main(void)
{
    CHECK_EQ_INT(valueAfterKSeconds(4, 5), 56);
    CHECK_EQ_INT(valueAfterKSeconds(5, 7), 330);
    CHECK_EQ_INT(valueAfterKSeconds(1, 1), 1);
    CHECK_EQ_INT(valueAfterKSeconds(3, 1), 3);

    puts("3179. Find the N-th Value After K Seconds: OK");
    return 0;
}
