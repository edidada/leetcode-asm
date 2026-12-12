# 4. Median of Two Sorted Arrays

[LeetCode](https://leetcode.com/problems/median-of-two-sorted-arrays/)

## 思路

双指针归并，但不真的合并：合并后总长 `t` 时中位数只依赖第 `(t-1)/2` 与 `t/2` 个元素（0 基），所以一边比较两个数组的当前元素、一边推进指针，走到 `k2` 就打住。

两个值都放进 64 位寄存器再 `cvtsi2sd`，避免 `(a+b)` 在 32 位里溢出；最后除以 `2.0`，结果按 System V ABI 放在 `xmm0`。

## 复杂度

- 时间：O(m+n)
- 空间：O(1)

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（含 400 组随机与归并参考实现对拍）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
