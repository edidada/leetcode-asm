#include "test_util.h"
#include <stdbool.h>

bool *camelMatch(char **queries, int queriesSize, char *pattern, int *returnSize);

int main(void)
{
    char *q[5] = {"FooBar", "FooBarTest", "FootBall", "FrameBuffer", "ForceFeedBack"};
    int n = 0;
    bool *r1 = camelMatch(q, 5, "FB", &n);
    CHECK_EQ_INT(n, 5);
    CHECK(r1[0] == true);
    CHECK(r1[1] == false);
    CHECK(r1[2] == true);
    CHECK(r1[3] == true);
    CHECK(r1[4] == false);

    bool *r2 = camelMatch(q, 5, "FoBa", &n);
    CHECK(r2[0] == true);
    CHECK(r2[1] == false);
    CHECK(r2[2] == true);
    CHECK(r2[3] == false);
    CHECK(r2[4] == false);

    bool *r3 = camelMatch(q, 5, "FoBaT", &n);
    CHECK(r3[0] == false);
    CHECK(r3[1] == true);
    CHECK(r3[2] == false);
    CHECK(r3[3] == false);
    CHECK(r3[4] == false);
    puts("1023. Camelcase Matching: OK");
    return 0;
}