# 1049. Last Stone Weight II（GAS 版）

[LeetCode](https://leetcode.com/problems/last-stone-weight-ii/)

## 思路

每次相消等价于给每块石头分配 `+` 或 `-` 号，最后剩下的重量就是两堆之差。于是问题变成「把石头分成两堆，使差值最小」——0/1 背包。

`target = sum / 2`，用布尔数组标记可达子集和，倒序枚举容量避免重复使用同一块石头。最后最大可达和 `t` 给出答案 `sum - 2t`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n · sum)
- 空间：O(sum)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。