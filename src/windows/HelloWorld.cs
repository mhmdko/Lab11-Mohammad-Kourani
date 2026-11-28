using System;
using System.Reflection;
[assembly: AssemblyTitle("Hello World - Mohammad Kourani")]
[assembly: AssemblyProduct("Hello World - Mohammad Kourani")]
[assembly: AssemblyVersion("1.0.0.0")]
class HelloWorld
{
    static int Main(string[] args)
    {
        if (args.Length == 0) { Console.WriteLine("Hello, World from Mohammad_Kourani!"); return 0; }
        if (args.Length == 1 && args[0] == "--help") {
            Console.WriteLine("Usage: helloworld.exe [--help | --version]");
            Console.WriteLine("Prints a greeting from Mohammad Kourani."); return 0;
        }
        if (args.Length == 1 && args[0] == "--version") { Console.WriteLine("helloworld 1.0.0"); return 0; }
        Console.Error.WriteLine("Unknown argument. Use --help for usage."); return 1;
    }
}
