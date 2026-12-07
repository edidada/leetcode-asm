# 303. Range Sum Query - Immutable

[LeetCode](https://leetcode.com/problems/range-sum-query-immutable/)

## 思路

前缀和：`pref[0]=0`，`pref[i+1]=pref[i]+nums[i]`，区间和即为 `pref[right+1]-pref[left]`。题目在 LeetCode 上以结构体方法给出，这里拆成 `buildPrefix` 与 `sumRange` 两个函数，便于纯 C 驱动测试。

## 复杂度

- 时间：构建 O(n)，查询 O(1)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
