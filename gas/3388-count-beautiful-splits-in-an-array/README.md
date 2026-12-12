# 3388. Count Beautiful Splits in an Array（GAS 版）

[LeetCode](https://leetcode.com/problems/count-beautiful-splits-in-an-array/)

## 思路

把数组切成三段 `nums1 = nums[0..i]`、`nums2 = nums[i+1..j]`、
`nums3 = nums[j+1..]`，切法美好当且仅当：

1. `nums1` 是 `nums2` 的前缀；
2. 或 `nums2` 是 `nums3` 的前缀。

条件 1 只与 `i` 有关，直接逐字符比较；条件 2 需要任意两后缀的 LCP，
用滚动 DP `lcp[s][m] = 1 + lcp[s+1][m+1]`（首字符相同时）从右往左计算，
每行只依赖下一行，因此只需两行 `uint16` 缓冲区。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
