# 1470. Shuffle the Array

[LeetCode](https://leetcode.com/problems/shuffle-the-array/)

## 思路

数组长度为 `2n`，前半段是 `nums[0..n-1]`，后半段是 `nums[n..2n-1]`。交错写入结果：`result[2i] = nums[i]`，`result[2i+1] = nums[n+i]`。

## 复杂度

- 时间：O(n)
- 空间：O(n)（返回结果）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
