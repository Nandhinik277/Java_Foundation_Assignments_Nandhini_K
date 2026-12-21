
import java.util.*;

class HubGraph {

    private final Map<String, List<String>> adjacencyList;

    HubGraph() {
        adjacencyList = new LinkedHashMap<>();

        for (int i = 1; i <= 10; i++) {
            String hub = String.format("H%02d", i);
            adjacencyList.put(hub, new ArrayList<>());
        }
    }

    void addRoute(String source, String destination) {
        adjacencyList.get(source).add(destination);
        adjacencyList.get(destination).add(source);
    }

    void displayGraph() {
        for (Map.Entry<String, List<String>> entry : adjacencyList.entrySet()) {
            System.out.println(entry.getKey() + " -> " + entry.getValue());
        }
    }

    List<String> bfs(String start, String destination) {

        Queue<String> queue = new LinkedList<>();
        Map<String, String> parent = new HashMap<>();
        Set<String> visited = new HashSet<>();

        queue.add(start);
        visited.add(start);
        parent.put(start, null);

        while (!queue.isEmpty()) {

            String current = queue.poll();

            if (current.equals(destination)) {
                break;
            }

            for (String neighbour : adjacencyList.get(current)) {

                if (!visited.contains(neighbour)) {
                    visited.add(neighbour);
                    parent.put(neighbour, current);
                    queue.add(neighbour);
                }
            }
        }

        if (!visited.contains(destination)) {
            return Collections.emptyList();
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

    void dfs(String current, Set<String> visited) {

        visited.add(current);

        for (String neighbour : adjacencyList.get(current)) {

            if (!visited.contains(neighbour)) {
                dfs(neighbour, visited);
            }
        }
    }

    void displayReachableHubs(String centralDepot) {

        Set<String> visited = new LinkedHashSet<>();

        dfs(centralDepot, visited);

        System.out.println("Reachable Hubs: " + visited);
        System.out.println("Total Reachable Hubs: " + visited.size());
    }

    boolean containsHub(String hub) {
        return adjacencyList.containsKey(hub);
    }
}

public class Set_3_Task_3_Graphs_Hub_Routing {

    public static void main(String[] args) {

        Scanner scanner = new Scanner(System.in);

        HubGraph graph = new HubGraph();

        graph.addRoute("H01", "H02");
        graph.addRoute("H01", "H03");
        graph.addRoute("H02", "H04");
        graph.addRoute("H02", "H05");
        graph.addRoute("H03", "H06");
        graph.addRoute("H04", "H07");
        graph.addRoute("H05", "H07");
        graph.addRoute("H06", "H08");
        graph.addRoute("H07", "H09");
        graph.addRoute("H08", "H09");
        graph.addRoute("H09", "H10");

        System.out.println("================================================");
        System.out.println(" LOGISTICS HUB ROUTING SYSTEM");
        System.out.println("================================================");

        System.out.println("\nHUB ROUTE ADJACENCY LIST");
        System.out.println("--------------------------------");

        graph.displayGraph();

        System.out.println("\nSHORTEST ROUTE USING BFS");
        System.out.println("--------------------------------");

        System.out.print("Enter Starting Hub: ");
        String start = scanner.nextLine().trim().toUpperCase();

        System.out.print("Enter Destination Hub: ");
        String destination = scanner.nextLine().trim().toUpperCase();

        if (!graph.containsHub(start) || !graph.containsHub(destination)) {
            System.out.println("Invalid hub code entered.");
        } else {

            List<String> shortestPath = graph.bfs(start, destination);

            if (shortestPath.isEmpty()) {
                System.out.println("No route available between the hubs.");
            } else {
                System.out.println("Shortest Route: "
                        + String.join(" -> ", shortestPath));

                System.out.println("Total Hops: "
                        + (shortestPath.size() - 1));
            }
        }

        System.out.println("\nDFS - HUBS REACHABLE FROM CENTRAL DEPOT");
        System.out.println("--------------------------------");

        graph.displayReachableHubs("H01");

        System.out.println("\n================================================");
        System.out.println(" HUB ROUTING ANALYSIS COMPLETED");
        System.out.println("================================================");

        scanner.close();
    }
}
