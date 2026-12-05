# 1576. Replace All ?'s to Avoid Consecutive Repeating Characters

[LeetCode](https://leetcode.com/problems/replace-all-s-to-avoid-consecutive-repeating-characters/)

## 思路

从左到右处理字符串。遇到 `?` 时从 `'a'` 开始尝试，选择第一个既不是前一个字符、也不是后一个字符的字母。因为最多只需要避开两个字母，所以一定能找到合法选择。替换直接原地进行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
