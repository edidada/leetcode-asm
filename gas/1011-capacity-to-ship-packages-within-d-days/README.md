# 1011. Capacity To Ship Packages Within D Days（GAS 版）

[LeetCode](https://leetcode.com/problems/capacity-to-ship-packages-within-d-days/)

## 思路

载重越大所需天数越少，具有单调性，可以二分答案。下界取最大单件重量，上界取全部重量之和。判定时按顺序贪心装船：累计超过当前载重就开新的一天。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log(sum))
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。