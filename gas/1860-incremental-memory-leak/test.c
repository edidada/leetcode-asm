#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *memLeak(int memory1, int memory2, int *returnSize);

static void check_case(int memory1, int memory2, int a, int b, int c)
{
    int return_size = -1;
    int expected[] = {a, b, c};
    int *result = memLeak(memory1, memory2, &return_size);
    CHECK_EQ_INT(return_size, 3);
    CHECK_INT_ARRAY(result, expected, 3);
}

int main(void)
{
    check_case(2, 2, 1, 0, 3);
    check_case(5, 0, 2, 0, 3);
    check_case(0, 0, 0, 0, 1);
    check_case(1, 0, 0, 0, 2);
    check_case(8, 11, 0, 4, 6);

    puts("1860. Incremental Memory Leak: OK");
    return 0;
}
