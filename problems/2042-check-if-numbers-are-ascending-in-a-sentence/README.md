# 2042. Check if Numbers Are Ascending in a Sentence

[LeetCode](https://leetcode.com/problems/check-if-numbers-are-ascending-in-a-sentence/)

## 思路

按 token 扫描字符串：遇到字母就跳过整个单词；遇到数字就解析出完整的多位
数字，并检查它是否严格大于上一个解析出的数字，一旦不满足立即返回 false。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
