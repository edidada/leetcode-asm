# 486. Predict the Winner

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：区间 DP。`dp[i][j]` 为当前玩家在 `[i,j]` 上相对对手的最大净胜分，转移 `max(nums[i]-dp[i+1][j], nums[j]-dp[i][j-1])`；最后 `dp[0][n-1] >= 0` 即先手不败。
- 复杂度：时间 O(n²)，空间 O(n²)（n ≤ 20，静态表）。

## 测试

- `[1,5,2]` → false；`[1,5,233,7]` → true；`[1]`、`[1,1]` → true。