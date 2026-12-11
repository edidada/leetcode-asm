# 2860. Happy Students（GAS 版）

[LeetCode](https://leetcode.com/problems/happy-students/)

## 思路

设选中 `k` 个学生。被选中的学生需要 `k > nums[i]`，未选中的学生需要 `k < nums[i]`，因此 `nums[i] == k` 的学生不允许存在。将数组排序后，被选中的一定是前 `k` 个元素，只需检查：

- `k == 0` 或 `nums[k-1] < k`
- `k == n` 或 `nums[k] > k`

枚举 `k = 0..n` 统计合法方案数。

## GAS 要点

- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)（原地排序）

