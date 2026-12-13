# 891. Sum of Subsequence Widths

升序排序后，每个 `a[i]` 作为最大值的次数是 `2^i`，作为最小值的次数是 `2^(n-1-i)`，故答案为 `sum a[i] * (2^i - 2^(n-1-i))`。值域 <= 1e5，用计数排序做到 O(n + V)。

- 时间 O(n + V)，空间 O(n + V)。