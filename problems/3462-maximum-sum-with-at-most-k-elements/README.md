# 3462. Maximum Sum With at Most K Elements

[LeetCode](https://leetcode.com/problems/maximum-sum-with-at-most-k-elements/)

## 思路

每行最多只能取 `limits[i]` 个元素，因此最优解一定取每行最大的若干个。先把每一行升序排序，只保留该行最大的 `limits[i]` 个值。

把所有保留下来的值放到一起排序，取最大的 `k` 个求和即可。

## 复杂度

- 时间：O(n * m log m + n * m log(n * m))
- 空间：O(n * m)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
