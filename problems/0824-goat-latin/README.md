# 824. Goat Latin

[LeetCode](https://leetcode.com/problems/goat-latin/)

## 思路

按空格切分单词：元音开头整词保留，辅音开头把首字母移到词尾；随后统一追加 `ma` 和第 `i` 个单词对应的 `i` 个 `a`。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
