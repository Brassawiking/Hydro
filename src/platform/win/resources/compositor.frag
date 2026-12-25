#version 330 core

in vec2 frag_uv;

uniform sampler2D compositeTexture;

out vec4 outColor;

void main() {
  outColor = texture(compositeTexture, frag_uv);
}
