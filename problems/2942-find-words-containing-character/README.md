# 2942. Find Words Containing Character

[LeetCode](https://leetcode.com/problems/find-words-containing-character/)

## 思路

依次检查每个单词的每个字符，一旦发现等于目标字符 `x`，就记录该单词的下标并跳到下一个单词。结果存放在静态数组中，并通过 `returnSize` 返回数量。

## 复杂度

- 时间：O(所有单词字符总数)
- 空间：O(结果数量)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
