# 916. Word Subsets（GAS 版）

[LeetCode](https://leetcode.com/problems/word-subsets/)

## 思路

对 words2 中每个字母取“在所有单词里出现次数的最大值”，得到总需求向量；再用它逐个检查 words1 是否满足。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(总字符数)
- 空间：O(字母表 + 结果数)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
