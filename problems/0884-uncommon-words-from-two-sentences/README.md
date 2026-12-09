# 884. Uncommon Words from Two Sentences

[LeetCode](https://leetcode.com/problems/uncommon-words-from-two-sentences/)

## 思路

把两句话切成词表（指针 + 长度），枚举每个词统计它在整个词表中出现的次数，只出现一次的就是答案，拷入字符池并收集指针。

## 复杂度

- 时间：O(W^2 * L)
- 空间：O(W + 总字符数)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
