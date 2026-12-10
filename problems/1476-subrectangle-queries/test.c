#include <stdbool.h>
#include "test_util.h"

typedef struct SubrectangleQueries SubrectangleQueries;

SubrectangleQueries *subrectangleQueriesCreate(int **rectangle, int rectangleSize, int *rectangleColSize);
void subrectangleQueriesUpdateSubrectangle(SubrectangleQueries *obj, int row1, int col1, int row2, int col2, int newValue);
int subrectangleQueriesGetValue(SubrectangleQueries *obj, int row, int col);
void subrectangleQueriesFree(SubrectangleQueries *obj);

int main(void)
{
    int r0[3] = {1, 2, 1};
    int r1[3] = {4, 3, 4};
    int r2[3] = {3, 2, 1};
    int r3[3] = {1, 1, 1};
    int *rect[4] = {r0, r1, r2, r3};
    int cs[4] = {3, 3, 3, 3};
    SubrectangleQueries *q = subrectangleQueriesCreate(rect, 4, cs);
    CHECK_EQ_INT(subrectangleQueriesGetValue(q, 0, 2), 1);
    subrectangleQueriesUpdateSubrectangle(q, 0, 0, 3, 2, 5);
    CHECK_EQ_INT(subrectangleQueriesGetValue(q, 0, 2), 5);
    CHECK_EQ_INT(subrectangleQueriesGetValue(q, 3, 1), 5);
    subrectangleQueriesUpdateSubrectangle(q, 3, 0, 3, 2, 10);
    CHECK_EQ_INT(subrectangleQueriesGetValue(q, 3, 1), 10);
    CHECK_EQ_INT(subrectangleQueriesGetValue(q, 0, 2), 5);
    subrectangleQueriesFree(q);

    int s0[3] = {1, 1, 1};
    int s1[3] = {2, 2, 2};
    int s2[3] = {3, 3, 3};
    int *rect2[3] = {s0, s1, s2};
    int cs2[3] = {3, 3, 3};
    SubrectangleQueries *q2 = subrectangleQueriesCreate(rect2, 3, cs2);
    CHECK_EQ_INT(subrectangleQueriesGetValue(q2, 0, 0), 1);
    subrectangleQueriesUpdateSubrectangle(q2, 0, 0, 2, 2, 100);
    CHECK_EQ_INT(subrectangleQueriesGetValue(q2, 0, 0), 100);
    CHECK_EQ_INT(subrectangleQueriesGetValue(q2, 2, 2), 100);
    subrectangleQueriesUpdateSubrectangle(q2, 1, 1, 2, 2, 20);
    CHECK_EQ_INT(subrectangleQueriesGetValue(q2, 2, 2), 20);
    CHECK_EQ_INT(subrectangleQueriesGetValue(q2, 0, 0), 100);
    subrectangleQueriesFree(q2);

    puts("1476. Subrectangle Queries: OK");
    return 0;
}