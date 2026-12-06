# 1813. Sentence Similarity III

[LeetCode](https://leetcode.com/problems/sentence-similarity-iii/)

## 思路

将两个句子按空格拆成单词，分别统计从头开始相同的单词数（前缀）和从尾开始相同的单词数（后缀）。若前缀数加后缀数不小于较短句子的单词数，说明可以在较长句子中删除一段连续单词得到较短句子，两句话相似。

## 复杂度

- 时间：O(n + m)，n、m 为两个句子的长度
- 空间：O(n + m)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
