# 1657. Determine if Two Strings Are Close

[LeetCode](https://leetcode.com/problems/determine-if-two-strings-are-close/)

## 思路

两个字符串能够通过交换字符位置和替换字符互相得到，当且仅当：

1. 长度相同；
2. 使用的字符集合完全相同；
3. 字符出现频次组成的多重集合相同。

统计两个字符串中 26 个字母的频次，检查集合后用插入排序比较频次数组。

## 复杂度

- 时间：O(n + 26^2)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
