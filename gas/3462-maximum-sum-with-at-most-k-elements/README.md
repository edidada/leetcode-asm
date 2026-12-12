# 3462. Maximum Sum With at Most K Elements（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-sum-with-at-most-k-elements/)

## 思路

每行最多只能取 `limits[i]` 个元素，因此最优解一定取每行最大的若干个。先把每一行升序排序，只保留该行最大的 `limits[i]` 个值。

把所有保留下来的值放到一起排序，取最大的 `k` 个求和即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n * m log m + n * m log(n * m))
- 空间：O(n * m)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
