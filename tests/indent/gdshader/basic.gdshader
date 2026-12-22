shader_type canvas_item;

uniform float speed : hint_range(0.0, 10.0) = 1.0;

struct Light {
    vec3 color;
    float energy;
};

float wave(float x) {
    return sin(
        x * speed
    );
}

void fragment() {
    vec4 tex = texture(TEXTURE, UV);
    if (tex.a < 0.5) {
        discard;
    } else {
        tex.rgb *= 2.0;
    }
    for (int i = 0; i < 4; i++) {
        tex.r += wave(float(i));
    }
    switch (int(tex.g)) {
        case 0:
            tex.b = 1.0;
            break;
        default:
            break;
    }
    COLOR = tex;
}
