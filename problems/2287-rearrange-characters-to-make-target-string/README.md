# 2287. Rearrange Characters to Make Target String

[LeetCode](https://leetcode.com/problems/rearrange-characters-to-make-target-string/)

## 思路

分别统计 `s` 与 `target` 中每个字母的出现次数。对 `target` 需要的每个字母，计算 `s` 中可用次数与所需次数的商，所有商的最小值就是能拼出的完整 `target` 个数。

## 复杂度

- 时间：O(|s| + |target|)
- 空间：O(1)（26 个计数器）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
