# 1002. Find Common Characters（GAS 版）

[LeetCode](https://leetcode.com/problems/find-common-characters/)

## 思路

统计每个单词里 26 个字母的出现次数，逐个字母对所有单词取最小值，就是公共字符的重数；再按重数展开成单字符字符串。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n * L)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
