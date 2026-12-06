# 2506. Count Pairs Of Similar Strings

[LeetCode](https://leetcode.com/problems/count-pairs-of-similar-strings/)

## 思路

两个字符串相似，当且仅当它们包含的字母集合（去重后）相同。用一个 26 位掩码表示每个单词的字母集合，然后用双重循环统计掩码相同的无序对 `(i, j)`（`i < j`）。

## 复杂度

- 时间：O(n² + 总字符数)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
