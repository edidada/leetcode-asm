#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxContainers(int n, int w, int maxWeight);

int main(void)
{
    CHECK_EQ_INT(maxContainers(4, 5, 20), 4);
    CHECK_EQ_INT(maxContainers(3, 4, 7), 1);
    CHECK_EQ_INT(maxContainers(2, 2, 100), 4);
    CHECK_EQ_INT(maxContainers(1, 1, 0), 0);
    CHECK_EQ_INT(maxContainers(5, 3, 60), 20);

    puts("3492. Maximum Containers on a Ship: OK");
    return 0;
}
