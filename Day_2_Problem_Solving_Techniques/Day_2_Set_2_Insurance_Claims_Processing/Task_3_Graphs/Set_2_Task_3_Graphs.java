
import java.util.*;

class ClaimApprovalGraph {

    private Map<String, List<String>> graph;

    ClaimApprovalGraph() {
        graph = new LinkedHashMap<>();
    }

    void addStage(String stage) {
        graph.putIfAbsent(stage, new ArrayList<>());
    }

    void addDependency(String from, String to) {
        graph.get(from).add(to);
    }

    List<String> shortestPath(String start, String destination) {

        if (!graph.containsKey(start) ||
            !graph.containsKey(destination)) {
            return new ArrayList<>();
        }

        Queue<String> queue = new LinkedList<>();
        Map<String, String> parent = new HashMap<>();
        Set<String> visited = new HashSet<>();

        queue.offer(start);
        visited.add(start);
        parent.put(start, null);

        while (!queue.isEmpty()) {

            String current = queue.poll();

            if (current.equals(destination)) {
                break;
            }

            for (String neighbor : graph.get(current)) {

                if (!visited.contains(neighbor)) {

                    visited.add(neighbor);
                    parent.put(neighbor, current);
                    queue.offer(neighbor);
                }
            }
        }

        if (!visited.contains(destination)) {
            return new ArrayList<>();
        }

        List<String> path = new ArrayList<>();

        String current = destination;

        while (current != null) {
            path.add(current);
            current = parent.get(current);
        }

        Collections.reverse(path);

        return path;
    }

    boolean hasCycle() {

        Set<String> visited = new HashSet<>();
        Set<String> recursionStack = new HashSet<>();

        for (String stage : graph.keySet()) {

            if (!visited.contains(stage)) {

                if (dfsCycle(stage, visited, recursionStack)) {
                    return true;
                }
            }
        }

        return false;
    }

    private boolean dfsCycle(
        String current,
        Set<String> visited,
        Set<String> recursionStack
    ) {

        visited.add(current);
        recursionStack.add(current);

        for (String neighbor : graph.get(current)) {

            if (!visited.contains(neighbor)) {

                if (dfsCycle(neighbor, visited, recursionStack)) {
                    return true;
                }

            } else if (recursionStack.contains(neighbor)) {

                return true;
            }
        }

        recursionStack.remove(current);

        return false;
    }

    void displayGraph() {

        for (String stage : graph.keySet()) {

            System.out.println(
                stage + " -> " + graph.get(stage)
            );
        }
    }
}

public class Set_2_Task_3_Graphs {

    public static void main(String[] args) {

        Scanner scanner = new Scanner(System.in);

        ClaimApprovalGraph graph = new ClaimApprovalGraph();

        System.out.println("================================================");
        System.out.println(" INSURANCE CLAIM APPROVAL SYSTEM");
        System.out.println("================================================");

        graph.addStage("Registration");
        graph.addStage("Assessment");
        graph.addStage("Surveyor");
        graph.addStage("Settlement");

        graph.addDependency("Registration", "Assessment");
        graph.addDependency("Assessment", "Surveyor");
        graph.addDependency("Surveyor", "Settlement");

        System.out.println("\nCLAIM APPROVAL GRAPH");
        System.out.println("--------------------------------");

        graph.displayGraph();

        System.out.println("\nSHORTEST PATH USING BFS");
        System.out.println("--------------------------------");

        System.out.print("Enter starting stage: ");
        String start = scanner.nextLine().trim();

        System.out.print("Enter destination stage: ");
        String destination = scanner.nextLine().trim();

        List<String> path =
            graph.shortestPath(start, destination);

        if (path.isEmpty()) {

            System.out.println("No valid path found.");

        } else {

            System.out.println(
                "Shortest Path: " + String.join(" -> ", path)
            );

            System.out.println(
                "Number of Transitions: " + (path.size() - 1)
            );
        }

        System.out.println("\nCIRCULAR DEPENDENCY CHECK");
        System.out.println("--------------------------------");

        if (graph.hasCycle()) {
            System.out.println("Circular dependency detected.");
        } else {
            System.out.println("No circular dependency detected.");
        }

        System.out.println("\nCYCLE DETECTION DEMONSTRATION");
        System.out.println("--------------------------------");

        System.out.println(
            "Adding dependency: Settlement -> Assessment"
        );

        graph.addDependency("Settlement", "Assessment");

        if (graph.hasCycle()) {
            System.out.println(
                "Circular dependency detected successfully!"
            );
        } else {
            System.out.println("No circular dependency detected.");
        }

        System.out.println("\n================================================");
        System.out.println(" CLAIM GRAPH ANALYSIS COMPLETED");
        System.out.println("================================================");

        scanner.close();
    }
}
