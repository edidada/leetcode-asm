#include "test_util.h"

int mirrorReflection(int p, int q);

int main(void)
{
    CHECK_EQ_INT(mirrorReflection(2, 1), 2);
    CHECK_EQ_INT(mirrorReflection(3, 1), 1);
    CHECK_EQ_INT(mirrorReflection(3, 2), 0);
    CHECK_EQ_INT(mirrorReflection(4, 2), 2);
    CHECK_EQ_INT(mirrorReflection(1, 1), 1);
    puts("858. Mirror Reflection: OK");
    return 0;
}