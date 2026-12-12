# 948. Bag of Tokens（GAS 版）

[LeetCode](https://leetcode.com/problems/bag-of-tokens/)

## 思路

先按能量值排序，双指针贪心：能量足够时用最小面值换 1 分（消耗能量），否则若已有分就翻面用最大面值换回能量（扣 1 分），过程中记录最大分数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)（含插入排序，n ≤ 1000）
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
