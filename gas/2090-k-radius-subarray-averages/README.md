# 2090. K Radius Subarray Averages（GAS 版）

[LeetCode](https://leetcode.com/problems/k-radius-subarray-averages/)

## 思路

固定长度 2k+1 的窗口滑动求和，窗口完整的中心位置填入平均值，其余为 -1。

## GAS 要点

- 窗口和用 64 位；除法用 idiv 保证向零截断。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
