
import java.util.*;

class MicroserviceGraph {

    private Map<String, List<String>> graph;

    MicroserviceGraph() {
        graph = new LinkedHashMap<>();
    }

    void addService(String service) {
        graph.putIfAbsent(service, new ArrayList<>());
    }


    void addDependency(String service, String prerequisite) {

        addService(service);
        addService(prerequisite);

        graph.get(prerequisite).add(service);
    }

    void displayGraph() {

        System.out.println("\nMICROSERVICE DEPENDENCY GRAPH");
        System.out.println("--------------------------------");

        for (String service : graph.keySet()) {

            System.out.print(service + " -> ");

            List<String> dependencies = graph.get(service);

            if (dependencies.isEmpty()) {
                System.out.println("No dependent services");
            } else {
                System.out.println(String.join(" -> ", dependencies));
            }
        }
    }

    void bfs(String start) {

        System.out.println("\nBFS TRAVERSAL");
        System.out.println("--------------------------------");

        if (!graph.containsKey(start)) {
            System.out.println("Starting service not found.");
            return;
        }

        Set<String> visited = new HashSet<>();
        Queue<String> queue = new LinkedList<>();

        visited.add(start);
        queue.offer(start);

        while (!queue.isEmpty()) {

            String current = queue.poll();

            System.out.print(current + " -> ");

            for (String neighbour : graph.get(current)) {

                if (!visited.contains(neighbour)) {

                    visited.add(neighbour);
                    queue.offer(neighbour);
                }
            }
        }

        System.out.println("END");
    }

    void dfs(String start) {

        System.out.println("\nDFS TRAVERSAL");
        System.out.println("--------------------------------");

        if (!graph.containsKey(start)) {
            System.out.println("Starting service not found.");
            return;
        }

        Set<String> visited = new HashSet<>();

        dfsRecursive(start, visited);

        System.out.println("END");
    }

    private void dfsRecursive(
            String current, Set<String> visited) {

        visited.add(current);

        System.out.print(current + " -> ");

        for (String neighbour : graph.get(current)) {

            if (!visited.contains(neighbour)) {
                dfsRecursive(neighbour, visited);
            }
        }
    }

    List<String> deploymentOrder() {

        Map<String, Integer> indegree = new LinkedHashMap<>();

        for (String service : graph.keySet()) {
            indegree.put(service, 0);
        }

        for (String service : graph.keySet()) {

            for (String dependent : graph.get(service)) {

                indegree.put(
                    dependent,
                    indegree.get(dependent) + 1
                );
            }
        }

        Queue<String> queue = new LinkedList<>();

        for (String service : graph.keySet()) {

            if (indegree.get(service) == 0) {
                queue.offer(service);
            }
        }

        List<String> order = new ArrayList<>();

        while (!queue.isEmpty()) {

            String current = queue.poll();

            order.add(current);

            for (String neighbour : graph.get(current)) {

                indegree.put(
                    neighbour,
                    indegree.get(neighbour) - 1
                );

                if (indegree.get(neighbour) == 0) {
                    queue.offer(neighbour);
                }
            }
        }

        if (order.size() != graph.size()) {
            return null;
        }

        return order;
    }

    boolean hasCycle() {

        Map<String, Integer> state = new HashMap<>();

        for (String service : graph.keySet()) {
            state.put(service, 0);
        }

        for (String service : graph.keySet()) {

            if (state.get(service) == 0) {

                if (detectCycleDFS(service, state)) {
                    return true;
                }
            }
        }

        return false;
    }

    private boolean detectCycleDFS(
            String current, Map<String, Integer> state) {

        state.put(current, 1);

        for (String neighbour : graph.get(current)) {

            if (state.get(neighbour) == 1) {
                return true;
            }

            if (state.get(neighbour) == 0) {

                if (detectCycleDFS(neighbour, state)) {
                    return true;
                }
            }
        }

        state.put(current, 2);

        return false;
    }
}

public class Set_1_Task_3_Graphs {

    public static void main(String[] args) {

        MicroserviceGraph system = new MicroserviceGraph();

        System.out.println("================================================");
        System.out.println(" E-COMMERCE MICROSERVICE DEPLOYMENT SYSTEM");
        System.out.println("================================================");

        system.addService("Cart");
        system.addService("Pricing");
        system.addService("Inventory");
        system.addService("Order");
        system.addService("Payment");

    
        system.addDependency("Cart", "Pricing");
        system.addDependency("Pricing", "Inventory");
        system.addDependency("Order", "Payment");
        system.addDependency("Payment", "Inventory");

        system.displayGraph();

    
        system.bfs("Inventory");

        system.dfs("Inventory");

        System.out.println("\nVALID DEPLOYMENT ORDER");
        System.out.println("--------------------------------");

        List<String> order = system.deploymentOrder();

        if (order != null) {

            for (int i = 0; i < order.size(); i++) {

                System.out.print(order.get(i));

                if (i < order.size() - 1) {
                    System.out.print(" -> ");
                }
            }

            System.out.println("\nAll services can be deployed.");
        } else {
            System.out.println(
                "Deployment order cannot be generated."
            );
        }

        System.out.println("\nCIRCULAR DEPENDENCY CHECK");
        System.out.println("--------------------------------");

        if (system.hasCycle()) {
            System.out.println(
                "Circular dependency detected!"
            );
        } else {
            System.out.println(
                "No circular dependency detected."
            );
        }

        System.out.println("\nCYCLE DETECTION DEMONSTRATION");
        System.out.println("--------------------------------");

        System.out.println(
            "Adding dependency: Inventory depends on Cart"
        );

        system.addDependency("Inventory", "Cart");

        if (system.hasCycle()) {
            System.out.println(
                "Circular dependency detected successfully!"
            );

            System.out.println(
                "Inventory -> Pricing -> Cart -> Inventory"
            );
        } else {
            System.out.println(
                "No circular dependency detected."
            );
        }

        System.out.println("\nDEPLOYMENT CHECK AFTER CYCLE");
        System.out.println("--------------------------------");

        if (system.deploymentOrder() == null) {
            System.out.println(
                "Deployment blocked due to circular dependency."
            );
        }

        System.out.println("\n================================================");
        System.out.println(" GRAPH OPERATIONS COMPLETED");
        System.out.println("================================================");
    }
}