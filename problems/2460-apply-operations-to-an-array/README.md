# 2460. Apply Operations to an Array

[LeetCode](https://leetcode.com/problems/apply-operations-to-an-array/)

## 思路

第一遍从左到右模拟操作：若 `nums[i] == nums[i+1]`，则 `nums[i] *= 2`、`nums[i+1] = 0`。第二遍用读写双指针原地收紧，将所有非零元素依次前移，其余位置保持 0，返回数组及新长度。

## 复杂度

- 时间：O(n)
- 空间：O(1)（原地修改）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
