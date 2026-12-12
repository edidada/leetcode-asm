#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int buttonWithLongestTime(int **events, int eventsSize, int *eventsColSize);

int main(void)
{
    int e1_0[] = {1, 2};
    int e1_1[] = {2, 5};
    int e1_2[] = {3, 9};
    int *e1[] = {e1_0, e1_1, e1_2};
    int cs1[] = {2, 2, 2};
    CHECK_EQ_INT(buttonWithLongestTime(e1, 3, cs1), 3);

    int e2_0[] = {10, 5};
    int e2_1[] = {20, 5};
    int *e2[] = {e2_0, e2_1};
    int cs2[] = {2, 2};
    CHECK_EQ_INT(buttonWithLongestTime(e2, 2, cs2), 10);

    int e3_0[] = {1, 2};
    int e3_1[] = {2, 4};
    int e3_2[] = {3, 6};
    int *e3[] = {e3_0, e3_1, e3_2};
    int cs3[] = {2, 2, 2};
    CHECK_EQ_INT(buttonWithLongestTime(e3, 3, cs3), 1);

    int e4_0[] = {5, 2};
    int e4_1[] = {2, 4};
    int *e4[] = {e4_0, e4_1};
    int cs4[] = {2, 2};
    CHECK_EQ_INT(buttonWithLongestTime(e4, 2, cs4), 2);

    puts("3386. Button with Longest Push Time: OK");
    return 0;
}
