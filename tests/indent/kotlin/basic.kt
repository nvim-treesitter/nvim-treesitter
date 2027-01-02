package example

import kotlin.math.PI

interface Shape {
    fun area(): Double
}

enum class Color {
    RED,
    GREEN,
}

data class Point(
    val x: Int,
    val y: Int,
)

class Circle(private val radius: Double) : Shape {
    val name: String = "circle"

    override fun area(): Double {
        if (radius < 0) {
            throw IllegalArgumentException(
                "negative radius",
            )
        } else if (radius == 0.0) {
            return 0.0
        }

        for (x in listOf(1, 2)) {
            println(x)
        }

        val squares = (0 until 10)
            .filter { it % 2 == 0 }
            .map { n ->
                n * n
            }
            .toList()

        val kind = when {
            radius > 1 -> "big"
            else -> {
                "small"
            }
        }

        val point = Point(
            x = 1,
            y = 2,
        )

        try {
            return PI * radius * radius
        } catch (e: Exception) {
            return 0.0
        } finally {
            println("done")
        }
    }

    companion object {
        fun unit(): Circle = Circle(1.0)
    }
}

fun main() {
    val shapes = listOf(
        Circle(1.0),
        Circle(2.0),
    )
    shapes.forEach { shape ->
        println(shape.area())
    }
}
