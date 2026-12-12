# 3356. Zero Array Transformation II（GAS 版）

[LeetCode](https://leetcode.com/problems/zero-array-transformation-ii/)

## 思路

如果前 `k` 个查询足够把数组变成全零，那么前 `k+1` 个查询也一定足够，具备单调性，因此可以二分答案 `k`。

判定 `check(k)` 用差分数组统计前 `k` 个查询对每个下标的覆盖次数，再与 `nums` 逐项比较。若所有查询仍不足则返回 `-1`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((n + m) log m)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
