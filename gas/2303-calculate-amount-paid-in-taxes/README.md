# 2303. Calculate Amount Paid in Taxes（GAS 版）

[LeetCode](https://leetcode.com/problems/calculate-amount-paid-in-taxes/)

## 思路

税档按上界递增给出。依次计算每个税档中实际落入的金额，乘以该档税率并累加。
为了避免浮点累计误差，先用整数计算总税额的 100 倍，最后除以 `100.0` 得到
`double` 结果。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

