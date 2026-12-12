# 46. Permutations

[LeetCode](https://leetcode.com/problems/permutations/)

## 思路

交换法回溯。先把 `nums` 拷到 `.bss` 工作数组（不修改调用方数组），`pm_rec(k)` 把 `work[k]` 依次与 `work[i] (i >= k)` 交换、递归 `k+1`、再换回来；`k == n` 时 `malloc(n*4)` 拷出一份结果。

结果指针数组与列宽数组都在 `.bss`，`*returnColumnSizes` 指向静态列宽数组、每项都是 `n`；只有每个排列是 `malloc` 的。`n <= 6` 时最多 720 个结果。

## 复杂度

- 时间：O(n! · n)
- 空间：O(n) 递归深度 + 输出

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（校验结果数量、元素多重集、无重复，并与参考枚举交叉验证）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
