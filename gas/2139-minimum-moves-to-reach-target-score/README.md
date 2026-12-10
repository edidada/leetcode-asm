# 2139. Minimum Moves to Reach Target Score（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-moves-to-reach-target-score/)

## 思路

正向考虑不容易确定何时翻倍，改为从 `target` 倒推：

- 还有翻倍次数时，如果当前值是偶数，直接除以 2 一定最优；
- 如果是奇数，先减 1 变成偶数再除以 2；
- 翻倍次数用完后，只能一步一步减到 1，剩余代价为 `target - 1`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log target)
- 空间：O(1)

