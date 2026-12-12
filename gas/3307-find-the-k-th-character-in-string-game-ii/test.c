#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char kthCharacter(long long k, int *operations, int operationsSize);

int main(void)
{
    int o1[] = {0, 0, 0};
    CHECK_EQ_INT(kthCharacter(5, o1, 3), 'a');
    CHECK_EQ_INT(kthCharacter(1, o1, 3), 'a');

    int o2[] = {0, 1, 0, 1};
    CHECK_EQ_INT(kthCharacter(10, o2, 4), 'b');

    int o3[] = {1};
    CHECK_EQ_INT(kthCharacter(1, o3, 1), 'a');
    CHECK_EQ_INT(kthCharacter(2, o3, 1), 'b');

    int o4[] = {0, 1};
    CHECK_EQ_INT(kthCharacter(4, o4, 2), 'b');
    CHECK_EQ_INT(kthCharacter(2, o4, 2), 'a');

    int o5[] = {1, 1, 1};
    CHECK_EQ_INT(kthCharacter(1, o5, 3), 'a');

    int o6[] = {1, 0, 1};
    CHECK_EQ_INT(kthCharacter(3, o6, 3), 'a');

    puts("3307. Find the K-th Character in String Game II: OK");
    return 0;
}
