# 1592. Rearrange Spaces Between Words

[LeetCode](https://leetcode.com/problems/rearrange-spaces-between-words/)

## 思路

先统计空格总数和单词数。若单词数大于 1，把空格尽量平均地放在相邻单词之间，余下的空格追加到末尾；若只有一个单词，则所有空格都放到末尾。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
