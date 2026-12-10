# 2171. Removing Minimum Number of Magic Beans（GAS 版）

[LeetCode](https://leetcode.com/problems/removing-minimum-number-of-magic-beans/)

## 思路

将豆子数组升序排序。枚举最终保留下来的值 `x = beans[i]`，那么所有小于 `x` 的豆子必须全部移除，大于 `x` 的豆子需要减少到 `x`。最终剩下的豆子总数为 `(n - i) * x`，而所有豆子的总和为 `total`，因此代价为：

`total - (n - i) * x`

对所有 `i` 取最小值即可。

## GAS 要点

- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 比较结果用 cmov 做无分支选择。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)（原地排序）

