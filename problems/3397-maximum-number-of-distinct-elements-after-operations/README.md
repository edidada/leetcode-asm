# 3397. Maximum Number of Distinct Elements After Operations

[LeetCode](https://leetcode.com/problems/maximum-number-of-distinct-elements-after-operations/)

## 思路

每个元素 `nums[i]` 可以被改成 `[nums[i]-k, nums[i]+k]` 中的任意整数。排序后
贪心：维护上一个被使用的值 `last`，对当前元素取

```
cand = max(nums[i] - k, last + 1)
```

只要 `cand <= nums[i] + k` 就采用它并让计数加一，否则该元素无法贡献新的
不同值。排序保证 `last` 单调，贪心选择最小可行值不会让后面的元素变差。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
