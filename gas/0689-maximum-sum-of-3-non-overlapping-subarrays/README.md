# 689. Maximum Sum of 3 Non-Overlapping Subarrays

先求所有长度为 `k` 的窗口和 `w[i]`（`i` 从 0 到 `n-k`）。

- `left[i]`：`0..i` 中窗口和最大的下标（并列取最小下标）。
- `right[i]`：`i..n-k` 中窗口和最大的下标（并列取最小下标）。
- 枚举中间窗口起点 `j`，左右两侧只能取 `left[j-k]` 与 `right[j+k]`，三者相加取最大。

`O(n)` 时间、`O(n)` 空间，答案天然是字典序最小的下标三元组。