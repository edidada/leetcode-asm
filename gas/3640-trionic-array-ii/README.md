# 3640. Trionic Array II（GAS 版）

[LeetCode](https://leetcode.com/problems/trionic-array-ii/)

## 思路

一个 trionic 子数组由“递增 + 递减 + 递增”三段组成，中间那段递减区间是固定的，因此只需最大化两侧递增段的和。

预处理两个 DP：

- `dp1[i]`：以 `i` 开头、长度至少为 2 的最大严格递增子数组和；
- `dp2[i]`：以 `i` 结尾、长度至少为 2 的最大严格递增子数组和。

枚举每一段极长严格递减区间 `[i, j]`（`i` 是峰、`j` 是谷），若两侧都能形成合法递增段，则候选和为

```
dp2[i] + dp1[j] - nums[i] - nums[j] + sum(nums[i..j])
```

所有候选取最大值即为答案。全程使用 64 位整数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
