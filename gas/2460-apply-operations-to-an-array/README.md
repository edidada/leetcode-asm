# 2460. Apply Operations to an Array（GAS 版）

[LeetCode](https://leetcode.com/problems/apply-operations-to-an-array/)

## 思路

第一遍从左到右模拟操作：若 `nums[i] == nums[i+1]`，则 `nums[i] *= 2`、`nums[i+1] = 0`。第二遍用读写双指针原地收紧，将所有非零元素依次前移，其余位置保持 0，返回数组及新长度。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)（原地修改）

