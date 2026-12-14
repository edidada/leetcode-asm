# 975. Odd Even Jump

从末尾向左递推，用两个 `dp` 数组表示「从下标 `i` 出发、下一步是奇数次跳跃 / 偶数次跳跃」时能否到达末尾。

- `nextOdd[i]`：右侧所有满足 `arr[j] >= arr[i]` 里，`arr[j]` 最小、下标最靠左的 `j`；
- `nextEven[i]`：右侧所有满足 `arr[j] <= arr[i]` 里，`arr[j]` 最大、下标最靠左的 `j`。

因为跳跃次数交替，`dpOdd[i] = dpEven[nextOdd[i]]`、`dpEven[i] = dpOdd[nextEven[i]]`，末尾两个值都是 1。

答案不是 `dpOdd[0]`，而是**所有**满足 `dpOdd[i] == 1` 的下标个数（每个下标都可以作为起点）。每个 `i` 向右线性扫一遍，总复杂度 `O(n²)`，`n <= 10⁴` 时约 10⁸ 次比较，实测远低于超时。
