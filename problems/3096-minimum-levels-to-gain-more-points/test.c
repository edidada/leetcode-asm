#include "test_util.h"

int minimumLevels(int *possible, int possibleSize);

int main(void)
{
    int a1[] = {1, 0, 0, 1};
    CHECK_EQ_INT(minimumLevels(a1, 4), 1);

    int a2[] = {0, 0};
    CHECK_EQ_INT(minimumLevels(a2, 2), -1);

    int a3[] = {1, 1, 1};
    CHECK_EQ_INT(minimumLevels(a3, 3), 2);

    int a4[] = {1, 0};
    CHECK_EQ_INT(minimumLevels(a4, 2), 1);

    int a5[] = {1, 1};
    CHECK_EQ_INT(minimumLevels(a5, 2), -1);

    puts("3096. Minimum Levels to Gain More Points: OK");
    return 0;
}
