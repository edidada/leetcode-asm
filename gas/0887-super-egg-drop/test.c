#include "leetcode.h"
#include "test_util.h"

int superEggDrop(int k, int n);

int main(void)
{
    CHECK_EQ_INT(superEggDrop(1, 2), 2);
    CHECK_EQ_INT(superEggDrop(2, 6), 3);
    CHECK_EQ_INT(superEggDrop(3, 14), 4);
    CHECK_EQ_INT(superEggDrop(2, 1), 1);
    CHECK_EQ_INT(superEggDrop(2, 2), 2);
    puts("887. Super Egg Drop: OK");
    return 0;
}