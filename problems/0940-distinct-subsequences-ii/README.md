# 940. Distinct Subsequences II

滚动统计不重复子序列总数：`total = 2*total - last[c]`，其中 `last[c]` 是上一轮结尾为 `c` 的方案数，最后减去空串。

- 时间 O(n)，空间 O(1)（26 个桶）。