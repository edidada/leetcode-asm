# 2452. Words Within Two Edits of Dictionary

[LeetCode](https://leetcode.com/problems/words-within-two-edits-of-dictionary/)

## 思路

对每个查询词，逐个与字典中的单词比较，统计同位置不同字符的个数（超过 2 即可提前停止）。只要存在差异不超过 2 的字典单词，就把该查询词加入静态指针数组。

## 复杂度

- 时间：O(q · d · L)
- 空间：O(q)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
