# 1451. Rearrange Words in a Sentence

[LeetCode](https://leetcode.com/problems/rearrange-words-in-a-sentence/)

## 思路

扫描句子记录每个单词的起始位置和长度，按长度做稳定插入排序以保持原相对顺序，
再拼接进静态缓冲区。输出时全部转小写，并把第一个字母大写。

## 复杂度

- 时间：O(n²)（单词数较少时近似线性；排序为插入排序）
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
