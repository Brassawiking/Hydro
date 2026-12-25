#version 330 compatibility // TODO: Fimpa bort

layout(location = 0) in vec2 position;

out vec2 frag_uv;

void main() {
  gl_Position = vec4(position, 0.0, 1.0);
  frag_uv = gl_MultiTexCoord0.xy;
}
