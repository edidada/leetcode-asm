# 3469. Find Minimum Cost to Remove Array Elements（GAS 版）

[LeetCode](https://leetcode.com/problems/find-minimum-cost-to-remove-array-elements/)

## 思路

每次只能从前三个元素中删掉两个，删完后会剩下一个，它继续参与下一轮。因此状态可以表示为 `(pos, carry)`：`nums[carry]` 是之前剩下的那个元素，`nums[pos..]` 还没处理。

从 `{carry, nums[pos], nums[pos+1]}` 中选两个删除，代价是二者最大值；枚举保留哪一个进行转移。元素不足三个时一次性删除，代价为剩余元素最大值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n^2)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
