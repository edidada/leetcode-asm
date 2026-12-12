# 1296. Divide Array in Sets of K Consecutive Numbers（GAS 版）

[LeetCode](https://leetcode.com/problems/divide-array-in-sets-of-k-consecutive-numbers/)

## 思路

1. 先判断 `n % k != 0` 直接返回 false；`k == 1` 直接返回 true。
2. 用两趟 16 位基数排序把数组升序排好（O(n + 65536)）。
3. 压缩成「值 → 出现次数」的游程数组 `runs`。
4. 从左到右扫描：若某个值 `v` 还剩 `c` 个，则必须从它开始拿走 `c` 组 `v, v+1, ..., v+k-1`。检查后续 `k-1` 个游程的值是否严格连续、剩余个数是否都 ≥ `c`，然后统一减去 `c`。任一步不满足即返回 false。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + 65536)
- 空间：O(n)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
