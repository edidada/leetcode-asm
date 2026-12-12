# 3399. Smallest Substring With Identical Characters II（GAS 版）

[LeetCode](https://leetcode.com/problems/smallest-substring-with-identical-characters-ii/)

## 思路

答案具有单调性：若最大长度 `L` 可行，则更大的长度也可行，于是二分答案。

判定 `L` 是否可行：

- `L == 1`：要求字符串中不存在相邻相同字符，只能变成 `0101...` 或
  `1010...`，取两种交替模式中失配数的较小值与 `numOps` 比较；
- `L >= 2`：按连续相同字符分段，长度为 `run` 的段需要 `run / (L + 1)`
  次翻转，累加后与 `numOps` 比较。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
