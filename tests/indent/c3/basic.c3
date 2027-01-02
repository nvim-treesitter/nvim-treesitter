module test;

struct Point
{
    int x;
    int y;
}

fn int add(int a, int b)
{
    if (a > 1)
    {
        b = a;
    }
    else
    {
        b = call(
            a,
            b
        );
    }
    for (int i = 0; i < 3; i++)
    {
        a += i;
    }
    return a;
}
