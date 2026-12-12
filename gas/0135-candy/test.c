#include "leetcode.h"
#include "test_util.h"

int candy(int *ratings, int ratingsSize);

int main(void)
{
    int a[] = {1, 0, 2};
    CHECK_EQ_INT(candy(a, 3), 5);

    int b[] = {1, 2, 2};
    CHECK_EQ_INT(candy(b, 3), 4);

    int c[] = {1, 3, 4, 5, 2};
    CHECK_EQ_INT(candy(c, 5), 11);

    int d[] = {1};
    CHECK_EQ_INT(candy(d, 1), 1);

    puts("135. Candy: OK");
    return 0;
}