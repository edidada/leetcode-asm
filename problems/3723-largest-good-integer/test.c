#include "test_util.h"

char *largestGoodInteger(int num, int sum);

int main(void)
{
    CHECK_STR_EQ(largestGoodInteger(2, 3), "30");
    CHECK_STR_EQ(largestGoodInteger(2, 17), "98");
    CHECK_STR_EQ(largestGoodInteger(1, 10), "");
    CHECK_STR_EQ(largestGoodInteger(2, 18), "99");
    CHECK_STR_EQ(largestGoodInteger(3, 1), "100");

    puts("3723. Largest Good Integer: OK");
    return 0;
}
