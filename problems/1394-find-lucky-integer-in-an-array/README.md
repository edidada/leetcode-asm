# 1394. Find Lucky Integer in an Array

[LeetCode](https://leetcode.com/problems/find-lucky-integer-in-an-array/)

## 思路

用频率数组统计 `1..500` 每个值出现的次数，然后从大到小检查是否存在「值等于出现次数」的数，第一个满足条件的即为最大幸运数；都不满足返回 `-1`。

## 复杂度

- 时间：O(n + 500)
- 空间：O(1)（固定大小计数数组）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
