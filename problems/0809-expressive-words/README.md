# 809. Expressive Words

[LeetCode](https://leetcode.com/problems/expressive-words/)

## 思路

把字符串与单词都按“同一字符的连续段”切分：段字符必须一致；S 的段长不能小于单词段长；如果 S 段更长，则长度必须 ≥ 3（否则无法由重复扩展得到）。

## 复杂度

- 时间：O(|s| + Σ|word|)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
