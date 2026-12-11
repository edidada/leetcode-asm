# 2256. Minimum Average Difference（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-average-difference/)

## 思路

先求总和，再从左往右维护前缀和。对每个下标 `i`：

- 左平均值 = `prefix[i+1] / (i+1)`
- 右平均值 = `(total - prefix[i+1]) / (n - i - 1)`，`i` 是最后一个元素时为 0

取绝对差最小且下标最小的位置。所有和与平均值都用 64 位整数计算。

## GAS 要点

- 64 位除法用 divq，被除数由 rdx:rax 给出。
- 比较结果用 cmov 做无分支选择。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

