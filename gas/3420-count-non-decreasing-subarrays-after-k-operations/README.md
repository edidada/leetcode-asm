# 3420. Count Non-Decreasing Subarrays After K Operations（GAS 版）

[LeetCode](https://leetcode.com/problems/count-non-decreasing-subarrays-after-k-operations/)

## 思路

把一个子数组变成非降序、且只能增加元素时，最小操作数等于

```
Σ (从左起的前缀最大值 - 当前元素)
```

从右往左枚举窗口左端 `l`，用单调队列维护窗口内“前缀最大值”的分块结构：
每个块记录值 `val` 和该值覆盖的元素个数 `cnt`，块值从左到右严格递增。

- 加入 `nums[l]`：把所有值 `<= nums[l]` 的块合并进来，累加
  `(nums[l] - val) * cnt` 到 `cost`；
- 若 `cost > k`，从右端删除元素：删除位置 `r` 会减少
  `最后一块的值 - nums[r]`，该块计数减到 0 就弹出；
- 此时 `[l, r]` 的所有右端都合法，答案加上 `r - l + 1`。

每个块的计数和代价都用 64 位累加，避免溢出。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
