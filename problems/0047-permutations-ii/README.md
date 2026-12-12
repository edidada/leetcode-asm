# 47. Permutations II

[LeetCode](https://leetcode.com/problems/permutations-ii/)

## 思路

拷贝后插入排序，回溯时用 used[] 标记已选位置；若 a[i]==a[i-1] 且 a[i-1] 还没被用过，就跳过（同一层只取相同的第一个）。结果写进静态缓冲，去重与顺序都一步到位。

## 复杂度

- 时间 O(n·n!)，空间 O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动（固定用例 + 与参考实现对拍）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
