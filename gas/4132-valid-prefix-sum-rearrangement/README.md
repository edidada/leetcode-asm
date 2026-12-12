# 4132. Valid Prefix Sum Rearrangement（GAS 版）

[LeetCode](https://leetcode.com/problems/valid-prefix-sum-rearrangement/)

## 思路

排序后前缀和单调递增，因此最多只有一个前缀会撞上 `k`（记该位置为 `i`）。

- 全部元素之和等于 `k`：无论怎么排，最后一个前缀都是 `k`，返回空数组。
- 第一个 `>= k` 的前缀严格大于 `k`（或不存在）：升序排列即为答案。
- 第一个 `>= k` 的前缀恰好等于 `k`：
  - 若 `i` 之后存在比 `a[i]` 更大的元素，把它提到位置 `i`，跨过 `k` 时严格大于 `k`，其后只增不减；
  - 否则尾部全部等于 `v = a[i]`：把最小元素移到末尾即可（只有最小值也等于 `v`，即整个数组同值时无解）。

## GAS 要点

- 排序复用 libc：`call qsort@PLT`，比较函数是本文件内的 `.Las_cmp_int`。
- 先拷贝到 `.bss` 缓冲区再排序，不修改调用方数组；返回指向静态输出缓冲区的指针。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动（校验结果确实是排列且不含等于 `k` 的前缀和）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
