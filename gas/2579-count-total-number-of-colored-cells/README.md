# 2579. Count Total Number of Colored Cells（GAS 版）

[LeetCode](https://leetcode.com/problems/count-total-number-of-colored-cells/)

## 思路

第 1 分钟有 1 个格子；之后每一分钟，外层新增 `4(n-1)` 个格子。累加得到：

```
1 + 4 * (1 + 2 + ... + (n-1)) = 1 + 2n(n-1)
```

直接用 64 位整数计算，避免溢出。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

