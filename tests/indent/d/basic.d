module app;

struct Point
{
    int x;
    int y;
}

int add(int a, int b)
{
    foreach (i; 0 .. 10)
    {
        a += i;
    }
    if (a > 1)
    {
        b = 1;
    }
    else
    {
        b = 2;
    }
    return a;
}
