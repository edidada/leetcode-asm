# 2760. Longest Even Odd Subarray With Threshold

[LeetCode](https://leetcode.com/problems/longest-even-odd-subarray-with-threshold/)

## 思路

枚举子数组起点 `l`，要求 `nums[l]` 是偶数且 `nums[l] <= threshold`。随后向右延伸，只要下一个元素不超过阈值且与前一元素奇偶性不同就继续；每个起点取长度最大值。

## 复杂度

- 时间：O(n²)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
