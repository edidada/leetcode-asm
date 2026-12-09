#include <stdbool.h>
#include "test_util.h"

int elevatorRequests(int n, int *requests, int requestsSize);

int main(void)
{
    int a[] = {2, 1, 4, 3};
    CHECK_EQ_INT(elevatorRequests(5, a, 4), 7);
    int b[] = {0, 0};
    CHECK_EQ_INT(elevatorRequests(2, b, 2), 0);
    int c[] = {4};
    CHECK_EQ_INT(elevatorRequests(5, c, 1), 4);

    puts("4020. Elevator Requests I: OK");
    return 0;
}