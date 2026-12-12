# 1095. Find in Mountain Array（GAS 版）

[LeetCode](https://leetcode.com/problems/find-in-mountain-array/)

## 思路

1. 二分找山顶：比较 `get(mid)` 与 `get(mid+1)`，若前者更小说明山顶在右侧，否则在左侧。
2. 先在山顶左侧（严格递增）二分找 `target`，命中即返回。
3. 左侧没有再到山顶右侧（严格递减）二分；仍未命中返回 -1。

整个过程只通过 `get` / `length` 两个接口访问数组，调用次数是 O(log n)。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现，接口函数由测试程序提供
- `test.c`：C 测试驱动（内含 MountainArray 接口）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。