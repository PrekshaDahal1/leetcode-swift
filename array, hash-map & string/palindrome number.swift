// Palindrome Number (LeetCode 9) - leetcode.com/problems/palindrome-number
// Approach: reverse the digits with % and /, then compare with the original.
//           Negative numbers are never palindromes because of the '-' sign.
// Time:  O(log10 x), since the loop runs once per digit and each step is O(1).
// Space: O(1), since only a few integer variables are used, whatever the size of x.

class Solution {
    func isPalindrome(_ x: Int) -> Bool {
        if x < 0 {
            return false
        }

        var remaining = x     // digits still to process
        var reversed = 0      // number built in reverse order

        while remaining > 0 {
            let digit = remaining % 10            // take the last digit
            reversed = reversed * 10 + digit      // add it to the reversed number
            remaining /= 10                       // remove the last digit
        }

        return reversed == x
    }
}
