// Best Time to Buy and Sell Stock (LeetCode 121) - leetcode.com/problems/best-time-to-buy-and-sell-stock
// Approach: one pass. Track the lowest price seen so far. For each day, if the price is lower, it becomes the new lowest. Otherwise, work out the profit of selling today (price minus lowest) and keep it if it beats the best profit so far.
// Time: O(n), one pass through the prices.
// Space: O(1), only two variables.

//Input:
//let prices: [Int] = [7, 1, 5, 3, 6, 4]
//Output: 5
//Explanation: Buy on day 2 (price = 1) and sell on day 5 (price = 6), profit = 6-1 = 5.
//Note that buying on day 2 and selling on day 1 is not allowed because you must buy before you sell.

class Solution {
    func bestTimeToBuy(_ prices: [Int]) -> Int {
        
        var bestPrice = 0;
        var lowestPrice = prices[0];
        
        for price in prices {
            if price < lowestPrice {
                lowestPrice = price
            } else {
                bestPrice = max(bestPrice, price - lowestPrice)
            }
        }
        return bestPrice
    }
}

let solution = Solution()
print(solution.bestTimeToBuy([7, 1, 5, 3, 6, 4]))

