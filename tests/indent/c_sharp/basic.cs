using System;
using System.Linq;

namespace Example.App
{
    public interface IShape
    {
        double Area();
    }

    public enum Color
    {
        Red,
        Green,
    }

    public record Point(int X, int Y);

    public class Circle : IShape
    {
        private readonly double radius;

        public double Radius
        {
            get { return radius; }
        }

        public string Name { get; set; } = "circle";

        public Circle(double radius)
        {
            this.radius = radius;
        }

        public double Area()
        {
            if (radius < 0)
            {
                throw new ArgumentException(
                    "negative radius",
                    nameof(radius));
            }
            else if (radius == 0)
            {
                return 0;
            }

            foreach (var x in new[] { 1, 2 })
            {
                Console.WriteLine(x);
            }

            var squares = Enumerable.Range(0, 10)
                .Where(n => n % 2 == 0)
                .Select(n =>
                {
                    return n * n;
                })
                .ToList();

            var point = new Point(1, 2)
            {
                X = 3,
            };

            switch (squares.Count)
            {
                case 0:
                    return 0;
                default:
                    break;
            }

            var kind = radius switch
            {
                > 1 => "big",
                _ => "small",
            };

            try
            {
                return Math.PI * radius * radius;
            }
            catch (Exception e) when (e is not null)
            {
                return 0;
            }
            finally
            {
                Console.WriteLine("done");
            }
        }
    }
}
