#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxOperations(char *s);

int main(void)
{
    static char a1[32];
    static char a2[32];
    static char a3[32];
    static char a4[32];
    static char a5[32];

    strcpy(a1, "1001101");
    strcpy(a2, "00111");
    strcpy(a3, "010010");
    strcpy(a4, "0");
    strcpy(a5, "1010");

    CHECK_EQ_INT(maxOperations(a1), 4);
    CHECK_EQ_INT(maxOperations(a2), 0);
    CHECK_EQ_INT(maxOperations(a3), 3);
    CHECK_EQ_INT(maxOperations(a4), 0);
    CHECK_EQ_INT(maxOperations(a5), 3);

    puts("3228. Maximum Number of Operations to Move Ones to the End: OK");
    return 0;
}
