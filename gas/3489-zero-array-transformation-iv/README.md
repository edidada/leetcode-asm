# 3489. Zero Array Transformation IV（GAS 版）

[LeetCode](https://leetcode.com/problems/zero-array-transformation-iv/)

## 思路

每个下标能被减掉的值是覆盖它的那些查询 val 的子集和。用位图（bitset，最大到 max(nums)）为每个下标维护可达子集和集合，按顺序处理查询：对区间内每个下标做 bits |= bits << val。每处理完一条查询就检查是否所有下标都能凑出自己的 nums[i]，第一次满足即返回该序号。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(q n maxV / 64)
- 空间：O(n maxV / 64)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
