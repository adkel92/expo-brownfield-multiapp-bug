import { View, Text, StyleSheet } from "react-native";

export default function Index() {
  return (
    <View style={styles.container}>
      <Text style={styles.title}>Sample App 2</Text>
      <Text style={styles.subtitle}>Brownfield framework: AppTwoRN</Text>
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    justifyContent: "center",
    alignItems: "center",
    backgroundColor: "#0f3460",
  },
  title: {
    fontSize: 32,
    fontWeight: "bold",
    color: "#16c79a",
  },
  subtitle: {
    fontSize: 16,
    color: "#999",
    marginTop: 8,
  },
});
