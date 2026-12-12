# 3478. Choose K Elements With Maximum Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/choose-k-elements-with-maximum-sum/)

## 思路

把下标按 `nums1` 升序排序。相同 `nums1` 的下标分成一组，处理前一组时，堆中保存的是所有 `nums1` 严格更小的下标对应的 `nums2` 中最大的最多 `k` 个值。

用一个大小为 `k` 的小根堆维护这些值及其和：

- 当前组的答案就是当前堆的和；
- 处理完当前组后，把组内下标对应的 `nums2` 插入堆，超过 `k` 个就弹出最小值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n + n log k)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
