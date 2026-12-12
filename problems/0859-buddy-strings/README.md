# 859. Buddy Strings

[LeetCode](https://leetcode.com/problems/buddy-strings/)

## 思路

长度必须相同。统计不匹配位置：恰好 2 个时检查字符交叉相等；0 个时必须存在重复字符（可互换两个相同字符）。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
