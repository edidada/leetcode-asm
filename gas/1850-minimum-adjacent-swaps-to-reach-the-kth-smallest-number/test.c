#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int getMinSwaps(char *num, int k);

int main(void)
{
    char a1[] = "5489355142";
    CHECK_EQ_INT(getMinSwaps(a1, 4), 2);

    char a2[] = "11112";
    CHECK_EQ_INT(getMinSwaps(a2, 4), 4);

    char a3[] = "00123";
    CHECK_EQ_INT(getMinSwaps(a3, 1), 1);

    char a4[] = "1";
    CHECK_EQ_INT(getMinSwaps(a4, 1), 0);

    char a5[] = "12";
    CHECK_EQ_INT(getMinSwaps(a5, 1), 1);

    puts("1850. Minimum Adjacent Swaps to Reach the K-th Smallest Number: OK");
    return 0;
}
