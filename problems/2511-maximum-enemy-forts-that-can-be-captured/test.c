#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int captureForts(int *forts, int fortsSize);

int main(void)
{
    int a1[] = {1, 0, 0, -1, 0, 0, 0, 1};
    CHECK_EQ_INT(captureForts(a1, 8), 3);

    int a2[] = {1, 0, 0, -1};
    CHECK_EQ_INT(captureForts(a2, 4), 2);

    int a3[] = {-1, -1, 0, -1};
    CHECK_EQ_INT(captureForts(a3, 4), 0);

    int a4[] = {0, 0, 0};
    CHECK_EQ_INT(captureForts(a4, 3), 0);

    int a5[] = {1, 0, 0, 0};
    CHECK_EQ_INT(captureForts(a5, 4), 0);

    int a6[] = {1, -1};
    CHECK_EQ_INT(captureForts(a6, 2), 0);

    int a7[] = {-1, 0, 0, 1};
    CHECK_EQ_INT(captureForts(a7, 4), 2);

    int a8[] = {1, 0, -1, 0, 1, 0, -1};
    CHECK_EQ_INT(captureForts(a8, 7), 1);

    int a9[] = {0, 1, 0, -1, 0};
    CHECK_EQ_INT(captureForts(a9, 5), 1);

    puts("2511. Maximum Enemy Forts That Can Be Captured: OK");
    return 0;
}
