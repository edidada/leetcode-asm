# 3133. Minimum Array End

[LeetCode](https://leetcode.com/problems/minimum-array-end/)

## 思路

数组严格递增且满足 `nums[i] & nums[i-1] == nums[i-1]`，即前一项的二进制位
必须全部包含在后一项中。为了让 `nums[n-1]` 最小，保留 `x` 中已为 1 的位，
再把 `n-1` 的二进制位从小到大依次填进 `x` 的 0 位即可。

## 复杂度

- 时间：O(log n + log x)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
