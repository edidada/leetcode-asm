# 2401. Longest Nice Subarray（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-nice-subarray/)

## 思路

“两两 AND 为 0”等价于窗口内所有数的二进制位互不重叠，也就是窗口 OR 掩码中不存在重复位。

双指针滑动窗口：右端加入前若掩码与该数有交集，就不断移出左端（`mask ^= nums[left]`，因为窗口内位不重复，异或等价于清位），再加入右端并更新最大长度。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
