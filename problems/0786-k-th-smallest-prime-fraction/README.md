# 786. K-th Smallest Prime Fraction

对答案做实数二分。每次用双指针统计 `a[i]/a[j] <= mid` 的分数个数（j 单调右移），并记录其中最接近 mid 的那个；个数达到 k 就收紧右界。

- 时间 O(n log(1/eps))，空间 O(1)。