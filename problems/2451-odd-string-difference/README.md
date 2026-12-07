# 2451. Odd String Difference

[LeetCode](https://leetcode.com/problems/odd-string-difference/)

## 思路

对每个单词计算相邻字符差分的签名。先找第一个与 `words[0]` 签名不同的单词 `j`；若还有其他单词与 `words[0]` 签名相同，则 `j` 是唯一不同的单词，否则 `words[0]` 就是答案。结果复制到静态缓冲区后返回。

## 复杂度

- 时间：O(n · L)
- 空间：O(L)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
