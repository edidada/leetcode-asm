# 3583. Count Special Triplets（GAS 版）

[LeetCode](https://leetcode.com/problems/count-special-triplets/)

## 思路

枚举中间下标 `j`，需要 `nums[i] == nums[j] * 2 == nums[k]`。先用 `right` 统计整个数组的频次，从左向右扫描；对每个 `j` 先把 `nums[j]` 从 `right` 移除，再累加 `left[nums[j]*2] * right[nums[j]*2]`，最后把 `nums[j]` 加入 `left`。结果对 `1e9+7` 取模。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + V)
- 空间：O(V)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
