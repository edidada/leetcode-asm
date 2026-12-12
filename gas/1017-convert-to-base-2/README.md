# 1017. Convert to Base -2（GAS 版）

[LeetCode](https://leetcode.com/problems/convert-to-base-2/)

## 思路

负二进制的转换和二进制类似，但余数按 `n & 1` 取（保证是 0 或 1），然后把 `n` 更新为 `(n - rem) / -2`。因为 `n - rem` 一定是偶数，先算术右移一位再取负即可，不用做除法。逐位写进缓冲后反转输出。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(log n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。