# 857. Minimum Cost to Hire K Workers

把工人按 `wage / quality` 升序排（比较时用交叉相乘 `w1*q2` 与 `w2*q1`，全程整数、避免浮点误差）。随后线性扫一遍：

- 维护一个**大小为 k 的 `quality` 最大堆**和当前堆内 `quality` 之和 `sum`；
- 每来一个工人先把 `quality` 入堆；若堆超过 k，就弹出最大的 `quality` 并从 `sum` 里减掉（保留更小的 quality 更省钱）；
- 当堆恰好有 k 个时，以当前工人的比值为基准，花费 `= sum * wage / quality`，取最小值。

正确性来自排序：当前工人是已扫描区间里比值最大的那位，只有在「所有选中者按同一比值付费、且不低于各自 wage」的前提下才合法。

结果用 SSE 标量算：`cvtsi2sd` 把 `sum`、`wage`、`quality` 转成双精度，`mulsd`、`divsd` 出结果，`comisd` 与当前最小值比较。注意本题是**5 个参数**，`k` 在 `r8d`（`wageSize` 未使用），这条曾在本地把 `wageSize` 当成 `k` 导致答案偏大。
