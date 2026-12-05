# 2839. Check if Strings Can be Made Equal With Operations I

[LeetCode](https://leetcode.com/problems/check-if-strings-can-be-made-equal-with-operations-i/)

## 思路

允许的操作是交换下标 `i` 与 `i + 2`，所以偶数下标上的字符可以任意重排，奇数下标上的字符也可以任意重排，但两个集合互不影响。长度为 4 时，分别比较偶数组 `{s[0], s[2]}` 和奇数组 `{s[1], s[3]}` 的字符多重集是否一致。

## 复杂度

- 时间：O(1)（长度固定为 4）
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
