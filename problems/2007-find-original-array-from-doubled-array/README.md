# 2007. Find Original Array From Doubled Array

[LeetCode](https://leetcode.com/problems/find-original-array-from-doubled-array/)

## 思路

把 `changed` 升序排序并统计每个值出现次数。从小到大处理：若 `x` 还有剩余，就必须与 `2x` 配对（`x = 0` 时与另一个 0 配对），否则说明无法还原，返回空数组。

## 复杂度

- 时间：O(n log n + V)，V 为值域
- 空间：O(n + V)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
