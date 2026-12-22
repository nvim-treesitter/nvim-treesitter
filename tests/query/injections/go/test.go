package main

func main() {
	re := regexp.MustCompile(`^a+$`)
//                         ^^^^ @regex
 // <- !@regex
	re = regexp.MustCompile("^b+$")
//                        ^^^^ @regex
	fmt.Printf("%d items", 3)
//           ^^ @printf
//                      ^ !@printf
	fmt.Fprintf(w, "%s", re)
//               ^^ @printf
}
