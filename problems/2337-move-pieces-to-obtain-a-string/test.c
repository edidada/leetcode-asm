#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

bool canChange(char *start, char *target);

int main(void)
{
    char s1[] = "_L__R__R_";
    char t1[] = "L______RR";
    CHECK(canChange(s1, t1));

    char s2[] = "R_L_";
    char t2[] = "__LR";
    CHECK(!canChange(s2, t2));

    char s3[] = "_R";
    char t3[] = "R_";
    CHECK(!canChange(s3, t3));

    char s4[] = "L_R";
    char t4[] = "L_R";
    CHECK(canChange(s4, t4));

    char s5[] = "R_L";
    char t5[] = "L_R";
    CHECK(!canChange(s5, t5));

    char s6[] = "___";
    char t6[] = "___";
    CHECK(canChange(s6, t6));

    puts("2337. Move Pieces to Obtain a String: OK");
    return 0;
}
