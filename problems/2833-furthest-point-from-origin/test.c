#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int furthestDistanceFromOrigin(char *moves);

int main(void)
{
    char s1[] = "L_RL__R";
    CHECK_EQ_INT(furthestDistanceFromOrigin(s1), 3);

    char s2[] = "_R__LL_";
    CHECK_EQ_INT(furthestDistanceFromOrigin(s2), 5);

    char s3[] = "_______";
    CHECK_EQ_INT(furthestDistanceFromOrigin(s3), 7);

    char s4[] = "L";
    CHECK_EQ_INT(furthestDistanceFromOrigin(s4), 1);

    char s5[] = "RRRR";
    CHECK_EQ_INT(furthestDistanceFromOrigin(s5), 4);

    puts("2833. Furthest Point From Origin: OK");
    return 0;
}
