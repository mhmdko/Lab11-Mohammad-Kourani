#include <stdio.h>
#include <string.h>
int main(int argc, char **argv)
{
    if (argc == 1) { puts("Hello, World from Mohammad_Kourani!"); return 0; }
    if (argc == 2 && strcmp(argv[1], "--help") == 0) {
        puts("Usage: helloworld [--help | --version]");
        puts("Prints a greeting from Mohammad Kourani."); return 0;
    }
    if (argc == 2 && strcmp(argv[1], "--version") == 0) { puts("helloworld 1.0.0"); return 0; }
    fputs("Unknown argument. Use --help for usage.\n", stderr); return 1;
}
