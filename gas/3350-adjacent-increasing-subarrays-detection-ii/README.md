# 3350. Adjacent Increasing Subarrays Detection II（GAS 版）

[LeetCode](https://leetcode.com/problems/adjacent-increasing-subarrays-detection-ii/)

## 思路

把数组划分成若干个极大的严格递增段，长度为 `len`。答案只有两种来源：

1. 同一段内部切出两段：`floor(len / 2)`；
2. 在相邻两段之间切分：`min(prevLen, curLen)`。

扫描一遍数组并维护段长，随时取最大值即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
