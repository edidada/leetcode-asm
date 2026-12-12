# 3867. Sum of GCD of Formed Pairs（GAS 版）

[LeetCode](https://leetcode.com/problems/sum-of-gcd-of-formed-pairs/)

## 思路

先在线性扫描中维护前缀最大值并算出 `prefixGcd[i]`，再用堆排序升序排列，然后双指针（最小 + 最大）逐对求 `gcd` 累加，落单的中间元素不计。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
