# 378. Kth Smallest Element in a Sorted Matrix

- 思路：在 `[matrix[0][0], matrix[n-1][n-1]]` 值域上二分，每轮统计「≤ mid 的元素个数」（每行再二分），找到第一个使计数 ≥ k 的值。
- 复杂度：时间 O(n log n log V)，空间 O(1)。

## 测试

3×3 第 8 小 → 13；单元素 → 自身；2×2 第 2 小 → 1。