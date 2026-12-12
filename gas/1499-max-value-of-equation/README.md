# 1499. Max Value of Equation（GAS 版）

[LeetCode](https://leetcode.com/problems/max-value-of-equation/)

## 思路

要最大化的式子可以拆成：

```
y_i + y_j + x_j - x_i = (y_j + x_j) + (y_i - x_i)
```

`points` 已按 `x` 升序，因此对每个 `j`，只需要在前面的点里找满足 `x_j - x_i <= k` 且 `y_i - x_i` 最大的点。

用单调队列维护 `y_i - x_i` 递减的下标序列：队头过期（`x_j - x_i > k`）就弹出；计算候选后把当前点入队（队尾值更小就弹出）。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

参数说明：`k` 在 `ecx`。

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
