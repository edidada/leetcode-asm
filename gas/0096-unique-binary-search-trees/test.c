#include "test_util.h"

int numTrees(int n);

int main(void)
{
    CHECK_EQ_INT(numTrees(3), 5);
    CHECK_EQ_INT(numTrees(1), 1);
    CHECK_EQ_INT(numTrees(2), 2);
    CHECK_EQ_INT(numTrees(5), 42);

    puts("96. Unique Binary Search Trees: OK");
    return 0;
}
