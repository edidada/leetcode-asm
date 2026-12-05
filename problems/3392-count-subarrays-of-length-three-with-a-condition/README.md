# 3392. Count Subarrays of Length Three With a Condition

[LeetCode](https://leetcode.com/problems/count-subarrays-of-length-three-with-a-condition/)

## 思路

枚举每个长度 3 的子数组起点 i，判断 `(nums[i] + nums[i+1]) * 2`
是否等于 `nums[i+2]`，相等则计数加一。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
