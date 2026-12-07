# 3038. Maximum Number of Operations With the Same Score I

[LeetCode](https://leetcode.com/problems/maximum-number-of-operations-with-the-same-score-i/)

## 思路

每次操作都删除数组最前面的两个元素，因此第一次操作的分数由 `nums[0] + nums[1]` 确定。之后依次检查 `nums[2] + nums[3]`、`nums[4] + nums[5]`……统计和等于该分数的连续数对个数。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
