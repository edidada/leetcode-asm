# 1763. Longest Nice Substring

[LeetCode](https://leetcode.com/problems/longest-nice-substring/)

## 思路

枚举所有子串。扩展右端点时，用两个 26 位掩码分别记录出现过的小写字母和大写字母。若两个掩码相等，说明子串中每个字母的大小写都同时出现，是 nice 子串。记录长度最大的一个并复制到静态缓冲区。

## 复杂度

- 时间：O(n²)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
