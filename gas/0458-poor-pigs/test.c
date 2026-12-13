#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    CHECK_EQ_INT(poorPigs(4, 15, 15), 2);
    CHECK_EQ_INT(poorPigs(4, 15, 30), 2);
    CHECK_EQ_INT(poorPigs(1, 1, 1), 0);
    CHECK_EQ_INT(poorPigs(1000, 15, 60), 5);
    CHECK_EQ_INT(poorPigs(2, 1, 1), 1);
    CHECK_EQ_INT(poorPigs(8, 15, 40), 2);

    puts("458. Poor Pigs: OK");
    return 0;
}
