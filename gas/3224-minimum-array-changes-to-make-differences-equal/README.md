# 3224. Minimum Array Changes to Make Differences Equal（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-array-changes-to-make-differences-equal/)

## 思路

每一对对称元素 `(nums[i], nums[n-1-i])` 独立。对目标差值 x：

- 原差值等于 x：0 次修改；
- `x <= max(max(a,b), k - min(a,b))`：1 次修改；
- 否则：2 次修改。

用差分数组统计每个 x 能“最多改 1 次”的对数，再加上原差值恰好为 x 的对数，取最大值。答案为 `2 * 对数 - 最大覆盖数`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + k)
- 空间：O(k)

