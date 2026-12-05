#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int finalValueAfterOperations(char **operations, int operationsSize);

int main(void)
{
    char *op1[] = {"--X", "X++", "++X"};
    CHECK_EQ_INT(finalValueAfterOperations(op1, 3), 1);

    char *op2[] = {"++X", "++X", "X++"};
    CHECK_EQ_INT(finalValueAfterOperations(op2, 3), 3);

    char *op3[] = {"X++", "++X", "--X", "X--"};
    CHECK_EQ_INT(finalValueAfterOperations(op3, 4), 0);

    char *op4[] = {"--X"};
    CHECK_EQ_INT(finalValueAfterOperations(op4, 1), -1);

    char *op5[] = {"++X", "++X", "++X", "++X"};
    CHECK_EQ_INT(finalValueAfterOperations(op5, 4), 4);

    char *op6[] = {"X--", "X--", "X--"};
    CHECK_EQ_INT(finalValueAfterOperations(op6, 3), -3);

    puts("2011. Final Value of Variable After Performing Operations: OK");
    return 0;
}
