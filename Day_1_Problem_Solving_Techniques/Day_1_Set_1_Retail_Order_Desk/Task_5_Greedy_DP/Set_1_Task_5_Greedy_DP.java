
package Day_1_Problem_Solving_Techniques.Day_1_Set_1_Retail_Order_Desk.Task_5_Greedy_DP;

import java.util.ArrayList;
import java.util.List;

public class Set_1_Task_5_Greedy_DP {

    static List<Integer> greedyChange(int amount, int[] coins) {

        List<Integer> result = new ArrayList<>();

        for (int coin : coins) {
            while (amount >= coin) {
                result.add(coin);
                amount -= coin;
            }
        }

        return result;
    }

    static List<Integer> minimumChange(int amount, int[] coins) {

        int[] dp = new int[amount + 1];
        int[] selectedCoin = new int[amount + 1];

        int infinity = amount + 1;

        for (int i = 1; i <= amount; i++) {
            dp[i] = infinity;
        }

        dp[0] = 0;

        for (int current = 1; current <= amount; current++) {

            for (int coin : coins) {

                if (coin <= current && dp[current - coin] != infinity) {

                    int newCount = dp[current - coin] + 1;

                    if (newCount < dp[current]) {
                        dp[current] = newCount;
                        selectedCoin[current] = coin;
                    }
                }
            }
        }

        if (dp[amount] == infinity) {
            return null;
        }

        List<Integer> result = new ArrayList<>();
        int remaining = amount;

        while (remaining > 0) {
            int coin = selectedCoin[remaining];
            result.add(coin);
            remaining -= coin;
        }

        return result;
    }

    static void displayResult(String method, List<Integer> coins) {

        System.out.println(method);
        System.out.println("Coins/Notes: " + coins);
        System.out.println("Total Count: " + coins.size());
        System.out.println();
    }

    public static void main(String[] args) {

        int refundAmount = 68;
        int[] denominations = {50, 20, 10, 5, 2, 1};

        System.out.println("--- REFUND CALCULATION ---");
        System.out.println("Refund Amount: Rs." + refundAmount);
        System.out.println("Available Denominations: [50, 20, 10, 5, 2, 1]\n");

        List<Integer> greedyResult =
                greedyChange(refundAmount, denominations);

        List<Integer> dpResult =
                minimumChange(refundAmount, denominations);

        displayResult("Greedy Approach:", greedyResult);
        displayResult("Dynamic Programming:", dpResult);

        int testAmount = 6;
        int[] testCoins = {4, 3, 1};

        System.out.println("--- GREEDY FAILURE EXAMPLE ---");
        System.out.println("Target Amount: Rs." + testAmount);
        System.out.println("Denominations: [4, 3, 1]\n");

        List<Integer> greedyTest =
                greedyChange(testAmount, testCoins);

        List<Integer> dpTest =
                minimumChange(testAmount, testCoins);

        displayResult("Greedy Approach:", greedyTest);
        displayResult("Dynamic Programming:", dpTest);

        System.out.println("--- FINAL COMPARISON ---");

        System.out.println("Greedy Coins Required: " + greedyTest.size());
        System.out.println("DP Coins Required: " + dpTest.size());

        if (dpTest.size() < greedyTest.size()) {
            System.out.println("Dynamic Programming gives the optimal result.");
        } else {
            System.out.println("Both approaches give the same result.");
        }

        System.out.println("\nRefund calculation completed.");
    }
}
